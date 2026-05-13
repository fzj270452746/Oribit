// LoopDriver.swift
// Oribit
//
// Coordinates the per-frame game loop: advances the spawn cadence timer,
// decides when to emit a new tile, and when to flip a lane direction.

import Foundation

struct LoopTick {
    let deltaTime: TimeInterval
    let shouldSpawn: Bool
    let shouldFlipLane: Bool
}

final class LoopDriver {

    private let cadence: SpawnTimer

    init(cadence: SpawnTimer) {
        self.cadence = cadence
    }

    func advance(currentTime: TimeInterval) -> LoopTick {
        let deltaTime = cadence.advance(currentTime: currentTime)
        return LoopTick(
            deltaTime: deltaTime,
            shouldSpawn: cadence.shouldSpawn(at: currentTime),
            shouldFlipLane: cadence.shouldFlipLane()
        )
    }

    func recordSpawn(at currentTime: TimeInterval) {
        cadence.recordSpawn(at: currentTime)
    }

    func reset() {
        cadence.reset()
    }

    var elapsed: TimeInterval {
        cadence.elapsed
    }
}
