// BoardSceneFactory.swift
// Oribit
//
// Protocol-backed factory so GameViewController never imports SpriteKit directly.
// Allows the scene to be swapped in tests without a real SKView.

import SpriteKit

protocol BoardSceneBuilding {
    func makeScene(for session: PlaySession, size: CGSize, output: BoardSceneOutput) -> BoardScene
}

final class BoardSceneFactory: BoardSceneBuilding {

    private let feedback: HapticAudioKit

    init(feedback: HapticAudioKit) {
        self.feedback = feedback
    }

    func makeScene(for session: PlaySession, size: CGSize, output: BoardSceneOutput) -> BoardScene {
        let scene = BoardScene(size: size, profile: session.profile, feedback: feedback)
        scene.output = output
        scene.scaleMode = .resizeFill
        return scene
    }
}
