// FXRenderer.swift
// Oribit
//
// Stateless helper that emits SpriteKit particle effects for spawn, match,
// combo ignition, and game-over bust events.

import UIKit
import SpriteKit

final class FXRenderer {

    func renderSpawnEffect(for glyph: Tile, at position: CGPoint, chipSide: CGFloat, in scene: SKScene) {
        let burst = SKShapeNode(circleOfRadius: chipSide * 0.7)
        burst.position = position
        burst.fillColor = .clear
        burst.strokeColor = PaletteKit.suitGlow(for: glyph.crest).withAlphaComponent(0.68)
        burst.lineWidth = 1.8
        burst.blendMode = .add
        scene.addChild(burst)
        burst.run(SKAction.sequence([
            SKAction.group([
                SKAction.scale(to: 2.0, duration: 0.32),
                SKAction.fadeOut(withDuration: 0.35)
            ]),
            SKAction.removeFromParent()
        ]))
    }

    func jiggle(_ chip: TileNode) {
        let nudge = SKAction.sequence([
            SKAction.scale(to: 1.06, duration: 0.06),
            SKAction.scale(to: 1.0, duration: 0.07)
        ])
        chip.run(nudge)
    }

    func renderMeldEffect(kind: MatchType, at point: CGPoint, in scene: SKScene) {
        let label = SKLabelNode(text: kind == .run ? "RUN" : kind == .trio ? "TRIO" : "PAIR")
        label.fontName = "AvenirNext-Heavy"
        label.fontSize = 22
        label.fontColor = .white
        label.position = point
        label.zPosition = 60
        scene.addChild(label)
        label.run(SKAction.sequence([
            SKAction.group([
                SKAction.moveBy(x: 0, y: 30, duration: 0.50),
                SKAction.fadeOut(withDuration: 0.6)
            ]),
            SKAction.removeFromParent()
        ]))

        let ring = SKShapeNode(circleOfRadius: 6)
        ring.position = point
        ring.strokeColor = .white
        ring.lineWidth = 1.8
        ring.glowWidth = 8
        ring.blendMode = .add
        scene.addChild(ring)
        ring.run(SKAction.sequence([
            SKAction.group([
                SKAction.scale(to: 16, duration: 0.42),
                SKAction.fadeOut(withDuration: 0.45)
            ]),
            SKAction.removeFromParent()
        ]))
    }

    func renderIgnition(at center: CGPoint, in scene: SKScene) {
        let aura = SKShapeNode(circleOfRadius: 4)
        aura.position = center
        aura.strokeColor = PaletteKit.saffron
        aura.lineWidth = 1.8
        aura.glowWidth = 10
        aura.blendMode = .add
        scene.addChild(aura)
        aura.run(SKAction.sequence([
            SKAction.group([
                SKAction.scale(to: 60, duration: 0.50),
                SKAction.fadeOut(withDuration: 0.55)
            ]),
            SKAction.removeFromParent()
        ]))
    }

    func renderBust(at center: CGPoint, in scene: SKScene) {
        let blast = SKShapeNode(circleOfRadius: 8)
        blast.position = center
        blast.strokeColor = PaletteKit.warning
        blast.lineWidth = 3
        blast.glowWidth = 16
        scene.addChild(blast)
        blast.run(SKAction.scale(to: 60, duration: 0.65))
        blast.run(SKAction.fadeOut(withDuration: 0.7))
    }
}
