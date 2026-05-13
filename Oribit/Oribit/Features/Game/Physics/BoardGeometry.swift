// BoardGeometry.swift
// Oribit
//
// Computes the orbital ring radii, angular speeds, and tile dimensions
// from the scene size and active GameConfig. Pure value type — no side effects.

import UIKit

struct BoardGeometry {
    let capacityPerLane: Int
    let radiiFactors: [CGFloat]
    let speedFactors: [CGFloat]
    let coreRadiusFactor: CGFloat
    let haloRadiusFactor: CGFloat

    static func make(for profile: GameConfig, size: CGSize) -> BoardGeometrySpec {
        let template = BoardGeometry(
            capacityPerLane: 7,
            radiiFactors: [0.42, 0.66, 0.90],
            speedFactors: [1.40, -1.05, 0.78],
            coreRadiusFactor: 0.55,
            haloRadiusFactor: 0.85
        )

        let outerLimit = LayoutMetrics.playRadius(maxBounds: CGRect(origin: .zero, size: size))
        let chipSide = LayoutMetrics.tileDimension(for: outerLimit)

        return BoardGeometrySpec(
            center: CGPoint(x: size.width / 2, y: size.height / 2),
            chipSide: chipSide,
            capacityPerLane: template.capacityPerLane,
            radii: template.radiiFactors.map { outerLimit * $0 },
            speeds: template.speedFactors.map { profile.baseAngularSpeed * $0 },
            coreRadius: chipSide * template.coreRadiusFactor,
            haloRadius: chipSide * template.haloRadiusFactor
        )
    }
}

struct BoardGeometrySpec {
    let center: CGPoint
    let chipSide: CGFloat
    let capacityPerLane: Int
    let radii: [CGFloat]
    let speeds: [CGFloat]
    let coreRadius: CGFloat
    let haloRadius: CGFloat
}
