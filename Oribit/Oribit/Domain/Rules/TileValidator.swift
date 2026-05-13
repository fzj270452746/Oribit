//
//  TileValidator.swift
//  Oribit
//

import Foundation

enum MatchType {
    case run    // 顺子
    case trio   // 刻子
    case pair   // 对子
}

struct MatchResult {
    let kind: MatchType
    let pieces: [Tile]
    let reward: Int
}

enum TileValidator {

    static func judge(trio: [Tile]) -> MatchResult? {
        guard trio.count == 3 else { return nil }

        if let _ = trio.first(where: { $0 != trio[0] }) {
            return runOf(trio).map { MatchResult(kind: .run, pieces: $0, reward: 60) }
        }
        return MatchResult(kind: .trio, pieces: trio, reward: 90)
    }

    static func judge(pair duo: [Tile]) -> MatchResult? {
        guard duo.count == 2, duo[0] == duo[1] else { return nil }
        return MatchResult(kind: .pair, pieces: duo, reward: 20)
    }

    private static func runOf(_ trio: [Tile]) -> [Tile]? {
        let crest = trio[0].crest
        guard trio.allSatisfy({ $0.crest == crest }) else { return nil }
        if crest == .crest { return nil }
        let sorted = trio.sorted { $0.pip < $1.pip }
        if sorted[1].pip == sorted[0].pip + 1, sorted[2].pip == sorted[1].pip + 1 {
            return sorted
        }
        return nil
    }
}
