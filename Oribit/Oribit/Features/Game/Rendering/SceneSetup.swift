// SceneSetup.swift
// Oribit
//
// One-time scene bootstrap: attaches the sweeper and effect layers,
// then delegates board layout to GameBoard.rebuild.

import SpriteKit

final class SceneSetup {

    func bootstrap(scene: SKScene, sweepers: SKNode, effectsLayer: SKNode) {
        scene.backgroundColor = .clear
        scene.scaleMode = .resizeFill
        if sweepers.parent == nil { scene.addChild(sweepers) }
        if effectsLayer.parent == nil { scene.addChild(effectsLayer) }
        sweepers.zPosition = 1
        effectsLayer.zPosition = 50
    }

    func relayoutBoard(_ board: GameBoard, in host: SKNode, sceneSize: CGSize, profile: GameConfig) {
        board.rebuild(in: host, size: sceneSize, profile: profile)
    }
}
