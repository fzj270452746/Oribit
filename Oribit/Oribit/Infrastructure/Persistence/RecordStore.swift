// RecordStore.swift
// Oribit
//
// Persists per-session high scores and run counts.
// registerRun() is the single write path; reset() wipes all keys atomically.

import Foundation

protocol RecordStore: AnyObject {
    var topScore: Int { get set }
    var topCombo: Int { get set }
    var totalRuns: Int { get set }

    func registerRun(score: Int, combo: Int)
    func reset()
}

final class DefaultsRecordStore: RecordStore {

    private enum Keys {
        static let topScore = "oribit.peak.score"
        static let topCombo = "oribit.peak.combo"
        static let totalRuns = "oribit.tally.runs"
    }

    private let store: UserDefaults

    init(store: UserDefaults = .standard) {
        self.store = store
    }

    var topScore: Int {
        get { store.integer(forKey: Keys.topScore) }
        set { store.set(newValue, forKey: Keys.topScore) }
    }

    var topCombo: Int {
        get { store.integer(forKey: Keys.topCombo) }
        set { store.set(newValue, forKey: Keys.topCombo) }
    }

    var totalRuns: Int {
        get { store.integer(forKey: Keys.totalRuns) }
        set { store.set(newValue, forKey: Keys.totalRuns) }
    }

    func registerRun(score: Int, combo: Int) {
        totalRuns += 1
        if score > topScore { topScore = score }
        if combo > topCombo { topCombo = combo }
    }

    func reset() {
        topScore = 0
        topCombo = 0
        totalRuns = 0
    }
}
