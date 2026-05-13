// PlaySession.swift
// Oribit
//
// Holds live game state for a single play-through.
// Bridges the UI layer (score display) with the persistence layer (stats recording).

import UIKit

struct ScoreState {
    let score: Int
    let combo: Int
    let stress: CGFloat

    static let zero = ScoreState(score: 0, combo: 0, stress: 0)
}

final class PlaySession {

    let profile: GameConfig

    private let settingsStore: PrefsStore
    private let statsStore: RecordStore

    private(set) var snapshot: ScoreState = .zero

    init(profile: GameConfig, settingsStore: PrefsStore, statsStore: RecordStore) {
        self.profile = profile
        self.settingsStore = settingsStore
        self.statsStore = statsStore
    }

    func consumeFirstRunGuideEligibility() -> Bool {
        guard !settingsStore.hasSeenFirstRunGuide else { return false }
        settingsStore.hasSeenFirstRunGuide = true
        return true
    }

    func updateSnapshot(score: Int, combo: Int, stress: CGFloat) {
        snapshot = ScoreState(score: score, combo: combo, stress: stress)
    }

    func resetProgress() {
        snapshot = .zero
    }

    func recordOutcome(score: Int, combo: Int) {
        statsStore.registerRun(score: score, combo: combo)
    }
}
