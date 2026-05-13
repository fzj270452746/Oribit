// AppComposer.swift
// Oribit
//
// Wires up the dependency graph and returns a ready-to-start AppCoordinator.
// All service lifetimes are managed here; nothing is created lazily elsewhere.

import UIKit

struct AppContext {
    let settingsStore: PrefsStore
    let statsStore: RecordStore
    let audioSessionConfigurator: AudioSetup
    let feedback: HapticAudioKit
    let gameSceneFactory: BoardSceneBuilding
}

enum AppComposer {

    static func makeCoordinator(for window: UIWindow) -> AppCoordinator {
        let settingsStore = DefaultsPrefsStore()
        let statsStore = DefaultsRecordStore()
        let audioSessionConfigurator = DefaultAudioSetup()
        let feedback = HapticAudioKit(
            soundEffectPlayer: DefaultSoundPlayer(settingsStore: settingsStore),
            hapticPlayer: DefaultHapticPlayer(settingsStore: settingsStore)
        )
        let gameSceneFactory = BoardSceneFactory(feedback: feedback)
        AlertPanel.sharedFeedback = feedback
        let environment = AppContext(
            settingsStore: settingsStore,
            statsStore: statsStore,
            audioSessionConfigurator: audioSessionConfigurator,
            feedback: feedback,
            gameSceneFactory: gameSceneFactory
        )

        return AppCoordinator(window: window, environment: environment)
    }
}
