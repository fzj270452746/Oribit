// StateRelay.swift
// Oribit
//
// Thin bridge between BoardScene and GameViewController.
// Converts internal game events into typed protocol callbacks.

import UIKit

final class StateRelay {

    weak var output: BoardSceneOutput?

    init(output: BoardSceneOutput? = nil) {
        self.output = output
    }

    func dispatchUpdate(score: Int, combo: Int, stress: CGFloat) {
        output?.gameplayScene(didUpdate: score, combo: combo, stress: stress)
    }

    func dispatchBust(score: Int, combo: Int) {
        output?.gameplaySceneDidBust(score: score, combo: combo)
    }

    func dispatchMeld(kind: MatchType, at point: CGPoint) {
        output?.gameplayScene(didMeld: kind, at: point)
    }
}
