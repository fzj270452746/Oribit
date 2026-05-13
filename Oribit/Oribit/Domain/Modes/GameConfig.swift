//
//  GameConfig.swift
//  Oribit
//

import Foundation

enum GameMode: String, CaseIterable {
    case classic
    case puzzle
    case chaos
    case speed
    case zen

    var caption: String {
        switch self {
        case .classic: return "Classic"
        case .puzzle:  return "Puzzle"
        case .chaos:   return "Chaos"
        case .speed:   return "Speed"
        case .zen:     return "Zen"
        }
    }

    var blurb: String {
        switch self {
        case .classic: return "Endless orbit, gradual surge."
        case .puzzle:  return "Solve the static board layout."
        case .chaos:   return "Lanes flip without warning."
        case .speed:   return "Time-pressed velocity sprint."
        case .zen:     return "No fail. Pure flow."
        }
    }
}

struct GameConfig {
    var mode: GameMode = .classic
    var laneCount: Int = 3
    var seedSpawnGap: TimeInterval = 1.6
    var minSpawnGap: TimeInterval = 0.55
    var baseAngularSpeed: CGFloat = 0.42

    var lossless: Bool { mode == .zen }
    var laneFlip: Bool { mode == .chaos }
    var hyperPaced: Bool { mode == .speed }

    static func make(for mode: GameMode) -> GameConfig {
        var rs = GameConfig()
        rs.mode = mode
        switch mode {
        case .classic:
            rs.seedSpawnGap = 1.7
            rs.baseAngularSpeed = 0.42
        case .puzzle:
            rs.seedSpawnGap = 4.0
            rs.minSpawnGap = 2.0
            rs.baseAngularSpeed = 0.32
        case .chaos:
            rs.seedSpawnGap = 1.5
            rs.minSpawnGap = 0.6
            rs.baseAngularSpeed = 0.5
        case .speed:
            rs.seedSpawnGap = 1.2
            rs.minSpawnGap = 0.45
            rs.baseAngularSpeed = 0.62
        case .zen:
            rs.seedSpawnGap = 2.4
            rs.minSpawnGap = 1.4
            rs.baseAngularSpeed = 0.3
        }
        return rs
    }
}
