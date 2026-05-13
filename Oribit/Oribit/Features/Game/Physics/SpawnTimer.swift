// SpawnTimer.swift
// Oribit
//
// Tracks elapsed time and tightens the spawn interval as the session progresses.
// Cadence is clamped to minSpawnGap so the game never becomes unplayable.

import Foundation

final class SpawnTimer {

    private let profile: GameConfig

    private(set) var lastFire: TimeInterval = 0
    private(set) var lastTick: TimeInterval = 0
    private(set) var spawnGap: TimeInterval
    private(set) var elapsed: TimeInterval = 0

    init(profile: GameConfig) {
        self.profile = profile
        self.spawnGap = profile.seedSpawnGap
    }

    func reset() {
        lastFire = 0
        lastTick = 0
        spawnGap = profile.seedSpawnGap
        elapsed = 0
    }

    func advance(currentTime: TimeInterval) -> TimeInterval {
        if lastTick == 0 { lastTick = currentTime }
        let dt = min(currentTime - lastTick, 1.0 / 30)
        lastTick = currentTime
        elapsed += dt
        return dt
    }

    func shouldSpawn(at currentTime: TimeInterval) -> Bool {
        currentTime - lastFire >= spawnGap
    }

    func recordSpawn(at currentTime: TimeInterval) {
        lastFire = currentTime
        tightenCadence()
    }

    func shouldFlipLane() -> Bool {
        guard profile.laneFlip else { return false }
        let tick = Int(elapsed * 10)
        return tick % 80 == 0 && tick > 0 && arc4random_uniform(40) == 0
    }

    private func tightenCadence() {
        let stage = elapsed / 30.0
        let factor = pow(0.92, stage)
        spawnGap = max(profile.minSpawnGap, profile.seedSpawnGap * factor)
    }
}
