//
//  RingTrack.swift
//  Oribit
//

import UIKit
import SpriteKit

final class RingTrack {

    let index: Int
    let radius: CGFloat
    var angularVelocity: CGFloat   // radians/sec; sign = direction
    let ringNode: SKShapeNode
    let glowNode: SKShapeNode
    private(set) var tenants: [TileNode] = []
    private let accent: UIColor

    init(index: Int, radius: CGFloat, angularVelocity: CGFloat, center: CGPoint) {
        self.index = index
        self.radius = radius
        self.angularVelocity = angularVelocity
        self.accent = PaletteKit.laneTint(for: index)

        let rim = SKShapeNode(circleOfRadius: radius)
        rim.strokeColor = accent.withAlphaComponent(0.68)
        rim.lineWidth = 1.8
        rim.fillColor = .clear
        rim.position = center
        rim.zPosition = 1
        self.ringNode = rim

        let halo = SKShapeNode(circleOfRadius: radius)
        halo.strokeColor = accent.withAlphaComponent(0.22)
        halo.lineWidth = 10
        halo.fillColor = .clear
        halo.position = center
        halo.zPosition = 0
        halo.blendMode = .add
        self.glowNode = halo
    }

    func attach(_ chip: TileNode) {
        tenants.append(chip)
        chip.lane = self
    }

    func detach(_ chip: TileNode) {
        tenants.removeAll { $0 === chip }
    }

    func reverse() {
        angularVelocity = -angularVelocity
        throb()
    }

    func throb() {
        let pulse = SKAction.sequence([
            SKAction.run { [weak self] in
                self?.glowNode.lineWidth = 18
                self?.glowNode.alpha = 0.95
            },
            SKAction.wait(forDuration: 0.08),
            SKAction.run { [weak self] in
                self?.glowNode.lineWidth = 10
                self?.glowNode.alpha = 1.0
            }
        ])
        glowNode.run(pulse)
    }

    func congestionRatio(capacity: Int) -> CGFloat {
        CGFloat(tenants.count) / CGFloat(max(1, capacity))
    }
}
