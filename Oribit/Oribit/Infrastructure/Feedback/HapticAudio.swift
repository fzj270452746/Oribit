// HapticAudio.swift
// Oribit
//
// Concrete implementations of SoundPlaying and HapticFiring.
// Both check the user preference flags before firing any system feedback.

import AVFoundation
import AudioToolbox
import UIKit

enum SoundCue {
    case laneShift
    case meld
    case combo
    case bust
    case tap
}

enum HapticStyle {
    case feather
    case ripple
    case jolt
}

protocol AudioSetup {
    func configureSession()
}

protocol SoundPlaying: AnyObject {
    func play(_ cue: SoundCue)
}

protocol HapticFiring: AnyObject {
    func playImpact(_ impact: HapticStyle)
    func playNotification(success: Bool)
}

struct HapticAudioKit {
    let soundEffectPlayer: SoundPlaying
    let hapticPlayer: HapticFiring
}

final class DefaultAudioSetup: AudioSetup {
    func configureSession() {
        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.ambient, mode: .default, options: [.mixWithOthers])
        try? session.setActive(true, options: [])
    }
}

final class DefaultSoundPlayer: SoundPlaying {

    private let settingsStore: PrefsStore

    init(settingsStore: PrefsStore) {
        self.settingsStore = settingsStore
    }

    func play(_ cue: SoundCue) {
        guard settingsStore.isSoundEnabled else { return }

        switch cue {
        case .laneShift: AudioServicesPlaySystemSound(1104)
        case .meld: AudioServicesPlaySystemSound(1105)
        case .combo: AudioServicesPlaySystemSound(1111)
        case .bust: AudioServicesPlaySystemSound(1053)
        case .tap: AudioServicesPlaySystemSound(1123)
        }
    }
}

final class DefaultHapticPlayer: HapticFiring {

    private let settingsStore: PrefsStore

    init(settingsStore: PrefsStore) {
        self.settingsStore = settingsStore
    }

    func playImpact(_ impact: HapticStyle) {
        guard settingsStore.isHapticsEnabled else { return }

        let generator: UIImpactFeedbackGenerator
        switch impact {
        case .feather:
            generator = UIImpactFeedbackGenerator(style: .light)
        case .ripple:
            generator = UIImpactFeedbackGenerator(style: .medium)
        case .jolt:
            generator = UIImpactFeedbackGenerator(style: .heavy)
        }

        generator.prepare()
        generator.impactOccurred()
    }

    func playNotification(success: Bool) {
        guard settingsStore.isHapticsEnabled else { return }

        let generator = UINotificationFeedbackGenerator()
        generator.prepare()
        generator.notificationOccurred(success ? .success : .warning)
    }
}
