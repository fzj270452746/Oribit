// PrefsStore.swift
// Oribit
//
// UserDefaults-backed settings store.
// Defaults to enabled for sound and haptics on first launch.

import Foundation

protocol PrefsStore: AnyObject {
    var isSoundEnabled: Bool { get set }
    var isHapticsEnabled: Bool { get set }
    var hasSeenFirstRunGuide: Bool { get set }
}

final class DefaultsPrefsStore: PrefsStore {

    private enum Keys {
        static let soundEnabled = "oribit.flag.melody"
        static let hapticsEnabled = "oribit.flag.tactile"
        static let firstRunGuideShown = "oribit.flag.firstrun"
    }

    private let store: UserDefaults

    init(store: UserDefaults = .standard) {
        self.store = store
    }

    var isSoundEnabled: Bool {
        get {
            if store.object(forKey: Keys.soundEnabled) == nil { return true }
            return store.bool(forKey: Keys.soundEnabled)
        }
        set { store.set(newValue, forKey: Keys.soundEnabled) }
    }

    var isHapticsEnabled: Bool {
        get {
            if store.object(forKey: Keys.hapticsEnabled) == nil { return true }
            return store.bool(forKey: Keys.hapticsEnabled)
        }
        set { store.set(newValue, forKey: Keys.hapticsEnabled) }
    }

    var hasSeenFirstRunGuide: Bool {
        get { store.bool(forKey: Keys.firstRunGuideShown) }
        set { store.set(newValue, forKey: Keys.firstRunGuideShown) }
    }
}
