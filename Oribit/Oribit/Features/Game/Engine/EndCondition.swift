// EndCondition.swift
// Oribit
//
// Evaluates whether the current board density triggers a game-over.
// Zen mode bypasses this check via the lossless flag on GameConfig.

import UIKit

struct EndState {
    let stress: CGFloat
    let shouldConclude: Bool
}

final class EndCondition {

    private let profile: GameConfig

    init(profile: GameConfig) {
        self.profile = profile
    }

    func evaluate(stress ratio: CGFloat) -> EndState {
        EndState(
            stress: min(1.0, ratio),
            shouldConclude: ratio > 1.0 && !profile.lossless
        )
    }
}
