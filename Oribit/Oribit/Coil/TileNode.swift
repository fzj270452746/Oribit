//
//  TileNode.swift
//  Oribit
//

import UIKit
import SpriteKit

final class TileNode: SKNode {

    let glyph: Tile
    weak var lane: RingTrack?
    var theta: CGFloat
    var birth: TimeInterval
    var idleTime: TimeInterval = 0
    var locked: Bool = false

    private let face: SKSpriteNode
    private let halo: SKShapeNode
    private let rim: SKShapeNode

    init(glyph: Tile, theta: CGFloat, side: CGFloat) {
        self.glyph = glyph
        self.theta = theta
        self.birth = CACurrentMediaTime()

        let texture = SKTexture(imageNamed: glyph.artKey)
        let card = SKSpriteNode(texture: texture, size: CGSize(width: side * 0.78, height: side * 0.78))
        self.face = card

        let plate = SKShapeNode(rectOf: CGSize(width: side, height: side), cornerRadius: side * 0.24)
        plate.fillColor = PaletteKit.parchment
        plate.strokeColor = PaletteKit.suitGlow(for: glyph.crest)
        plate.lineWidth = 1.8
        self.rim = plate

        let aura = SKShapeNode(circleOfRadius: side * 0.62)
        aura.strokeColor = PaletteKit.suitGlow(for: glyph.crest).withAlphaComponent(0.30)
        aura.fillColor = .clear
        aura.lineWidth = 8
        aura.blendMode = .add
        aura.alpha = 0.0
        self.halo = aura

        super.init()

        addChild(halo)
        addChild(rim)
        addChild(face)
        zPosition = 5
    }

    required init?(coder: NSCoder) { fatalError() }

    var radius: CGFloat {
        ((face.size.width) * 0.5)
    }

    func paintSpotlight(_ on: Bool) {
        halo.removeAllActions()
        if on {
            halo.alpha = 0.9
            let pulse = SKAction.repeatForever(SKAction.sequence([
                SKAction.fadeAlpha(to: 0.4, duration: 0.32),
                SKAction.fadeAlpha(to: 0.95, duration: 0.32)
            ]))
            halo.run(pulse)
        } else {
            halo.run(SKAction.fadeAlpha(to: 0, duration: 0.16))
        }
    }

    func slideTo(lane other: RingTrack, center: CGPoint, completion: @escaping () -> Void) {
        locked = true
        let target = CGPoint(
            x: center.x + cos(theta) * other.radius,
            y: center.y + sin(theta) * other.radius
        )
        let move = SKAction.move(to: target, duration: 0.20)
        move.timingMode = .easeInEaseOut
        run(move) { [weak self] in
            self?.locked = false
            completion()
        }
    }

    func vanish(completion: @escaping () -> Void) {
        locked = true
        let scale = SKAction.scale(to: 1.4, duration: 0.16)
        let fade = SKAction.fadeOut(withDuration: 0.18)
        run(SKAction.group([scale, fade])) { [weak self] in
            self?.removeFromParent()
            completion()
        }
    }
}
