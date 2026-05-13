// ScoreEngine.swift
// Oribit
//
// Stateful score accumulator. Scans all RingTracks for valid matches each frame,
// applies combo multipliers, and returns a diff for the HUD to render.

import UIKit

struct MatchEvent {
    let verdict: MatchResult
    let chips: [TileNode]
    let pivot: CGPoint
}

struct ScoreUpdate {
    let score: Int
    let combo: Int
    let hottestCombo: Int
}

final class ScoreEngine {

    private(set) var score: Int = 0
    private(set) var combo: Int = 0
    private(set) var hottestCombo: Int = 0

    func reset() {
        score = 0
        combo = 0
        hottestCombo = 0
    }

    func evaluateMelds(on lanes: [RingTrack]) -> (update: ScoreUpdate?, resolutions: [MatchEvent]) {
        var collapsed: Set<ObjectIdentifier> = []
        var totalAward = 0
        var resolutions: [MatchEvent] = []

        for lane in lanes {
            let pool = lane.tenants
            guard pool.count >= 3 else { continue }

            for i in 0..<pool.count {
                for j in (i + 1)..<pool.count {
                    for k in (j + 1)..<pool.count {
                        let trio = [pool[i], pool[j], pool[k]]
                        if trio.contains(where: { collapsed.contains(ObjectIdentifier($0)) }) { continue }
                        guard let verdict = TileValidator.judge(trio: trio.map(\.glyph)) else { continue }

                        totalAward += verdict.reward
                        trio.forEach { collapsed.insert(ObjectIdentifier($0)) }
                        resolutions.append(
                            MatchEvent(
                                verdict: verdict,
                                chips: trio,
                                pivot: pivot(of: trio)
                            )
                        )
                    }
                }
            }
        }

        guard totalAward > 0 else { return (nil, resolutions) }

        combo += 1
        hottestCombo = max(hottestCombo, combo)
        score += totalAward * max(1, combo)

        return (
            ScoreUpdate(score: score, combo: combo, hottestCombo: hottestCombo),
            resolutions
        )
    }

    private func pivot(of chips: [TileNode]) -> CGPoint {
        let sum = chips.reduce(CGPoint.zero) {
            CGPoint(x: $0.x + $1.position.x, y: $0.y + $1.position.y)
        }
        return CGPoint(x: sum.x / CGFloat(chips.count), y: sum.y / CGFloat(chips.count))
    }
}
