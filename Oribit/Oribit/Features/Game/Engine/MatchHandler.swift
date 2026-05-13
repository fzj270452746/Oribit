// MatchHandler.swift
// Oribit
//
// Resolves a detected tile match: dispatches the UI event, triggers the
// particle effect, and removes matched TileNodes from their RingTrack.

import UIKit
import SpriteKit

final class MatchHandler {

    private let dispatcher: StateRelay
    private let effects: FXRenderer

    init(dispatcher: StateRelay, effects: FXRenderer) {
        self.dispatcher = dispatcher
        self.effects = effects
    }

    func resolve(_ resolution: MatchEvent, in scene: SKScene) {
        dispatcher.dispatchMeld(kind: resolution.verdict.kind, at: resolution.pivot)
        effects.renderMeldEffect(kind: resolution.verdict.kind, at: resolution.pivot, in: scene)

        for chip in resolution.chips {
            chip.locked = true
            chip.lane?.detach(chip)
            chip.vanish { }
        }
    }
}
