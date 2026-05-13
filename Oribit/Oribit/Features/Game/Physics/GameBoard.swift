// GameBoard.swift
// Oribit
//
// Manages the three concentric RingTracks and all TileNodes orbiting them.
// Handles tile spawning, angular rotation each frame, and density measurement.

import UIKit
import SpriteKit

final class GameBoard {

    private(set) var capacityPerLane: Int

    private(set) var lanes: [RingTrack] = []
    private(set) var center: CGPoint = .zero
    private(set) var chipSide: CGFloat = 44

    init(capacityPerLane: Int = 7) {
        self.capacityPerLane = capacityPerLane
    }

    func rebuild(in host: SKNode, size: CGSize, profile: GameConfig) {
        host.removeAllChildren()
        for chip in allChips() { chip.removeFromParent() }
        lanes.removeAll()

        let spec = BoardGeometry.make(for: profile, size: size)
        center = spec.center
        chipSide = spec.chipSide
        capacityPerLane = spec.capacityPerLane

        for index in 0..<profile.laneCount {
            let lane = RingTrack(
                index: index,
                radius: spec.radii[min(index, spec.radii.count - 1)],
                angularVelocity: spec.speeds[min(index, spec.speeds.count - 1)],
                center: center
            )
            host.addChild(lane.glowNode)
            host.addChild(lane.ringNode)
            lanes.append(lane)
        }

        let core = SKShapeNode(circleOfRadius: spec.coreRadius)
        core.position = center
        core.fillColor = PaletteKit.violet.withAlphaComponent(0.60)
        core.strokeColor = PaletteKit.azureBeam
        core.lineWidth = 1.4
        core.glowWidth = 6
        core.zPosition = 0.5
        host.addChild(core)

        let halo = SKShapeNode(circleOfRadius: spec.haloRadius)
        halo.position = center
        halo.fillColor = .clear
        halo.strokeColor = PaletteKit.azureBeam.withAlphaComponent(0.30)
        halo.lineWidth = 1.8
        halo.glowWidth = 12
        halo.blendMode = .add
        halo.zPosition = 0.4
        halo.run(SKAction.repeatForever(SKAction.sequence([
            SKAction.scale(to: 1.18, duration: 1.4),
            SKAction.scale(to: 1.0, duration: 1.4)
        ])))
        host.addChild(halo)
    }

    func revolve(dt: TimeInterval) {
        for lane in lanes {
            for chip in lane.tenants where !chip.locked {
                chip.theta += lane.angularVelocity * CGFloat(dt)
                chip.position = position(for: chip.theta, on: lane)
            }
        }
    }

    func spawnGlyph(_ glyph: Tile, in scene: SKScene) -> TileNode? {
        let viable = lanes.filter { $0.tenants.count < capacityPerLane }
        guard let lane = viable.randomElement() ?? lanes.last else { return nil }
        guard lane.tenants.count < capacityPerLane else { return nil }

        let chip = TileNode(glyph: glyph, theta: openingAngle(in: lane), side: chipSide)
        chip.position = position(for: chip.theta, on: lane)
        scene.addChild(chip)
        lane.attach(chip)
        chip.setScale(0.4)
        chip.run(SKAction.scale(to: 1, duration: 0.16))
        return chip
    }

    func pickChip(at point: CGPoint) -> TileNode? {
        var nearest: TileNode?
        var minDistance: CGFloat = chipSide * 1.05

        for chip in allChips() where !chip.locked {
            let distance = hypot(chip.position.x - point.x, chip.position.y - point.y)
            if distance < minDistance {
                minDistance = distance
                nearest = chip
            }
        }

        return nearest
    }

    func canPromote(_ chip: TileNode) -> Bool {
        guard let lane = chip.lane, lanes.count > 1 else { return false }
        return !collides(lane: targetLane(for: lane), at: chip.theta)
    }

    func promote(_ chip: TileNode, completion: @escaping () -> Void) {
        guard let lane = chip.lane, lanes.count > 1 else { return }
        let target = targetLane(for: lane)
        lane.detach(chip)
        target.attach(chip)
        chip.idleTime = 0
        chip.slideTo(lane: target, center: center, completion: completion)
    }

    func reverseRandomLane() {
        lanes.randomElement()?.reverse()
    }

    func throbAllLanes() {
        for lane in lanes { lane.throb() }
    }

    func sweepIdle(dt: TimeInterval) {
        for chip in allChips() { chip.idleTime += dt }
    }

    func density() -> CGFloat {
        let total = lanes.reduce(0) { $0 + $1.tenants.count }
        let capacity = capacityPerLane * lanes.count
        return CGFloat(total) / CGFloat(max(1, capacity))
    }

    private func targetLane(for lane: RingTrack) -> RingTrack {
        let nextIndex = lane.index == 0 ? lanes.count - 1 : lane.index - 1
        return lanes[nextIndex]
    }

    private func openingAngle(in lane: RingTrack) -> CGFloat {
        var attempt = CGFloat.random(in: 0...(2 * .pi))
        var tries = 0
        while collides(lane: lane, at: attempt) && tries < 18 {
            attempt = CGFloat.random(in: 0...(2 * .pi))
            tries += 1
        }
        return attempt
    }

    private func collides(lane: RingTrack, at theta: CGFloat) -> Bool {
        let arcGap: CGFloat = chipSide / lane.radius * 1.05
        for tenant in lane.tenants {
            let delta = abs(angleDelta(theta, tenant.theta))
            if delta < arcGap { return true }
        }
        return false
    }

    private func angleDelta(_ a: CGFloat, _ b: CGFloat) -> CGFloat {
        var delta = (a - b).truncatingRemainder(dividingBy: .pi * 2)
        if delta > .pi { delta -= .pi * 2 }
        if delta < -.pi { delta += .pi * 2 }
        return delta
    }

    private func position(for theta: CGFloat, on lane: RingTrack) -> CGPoint {
        CGPoint(
            x: center.x + cos(theta) * lane.radius,
            y: center.y + sin(theta) * lane.radius
        )
    }

    private func allChips() -> [TileNode] {
        var output: [TileNode] = []
        for lane in lanes { output.append(contentsOf: lane.tenants) }
        return output
    }
}
