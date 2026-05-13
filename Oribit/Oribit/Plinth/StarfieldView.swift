//
//  StarfieldView.swift
//  Oribit
//

import UIKit

final class StarfieldView: UIView {

    private let frostA = CAGradientLayer()
    private let frostB = CAGradientLayer()
    private let starsLayer = CAEmitterLayer()

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = PaletteKit.abyss
        forge()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        backgroundColor = PaletteKit.abyss
        forge()
    }

    private func forge() {
        frostA.colors = [
            PaletteKit.abyss.cgColor,
            PaletteKit.twilight.cgColor,
            PaletteKit.violet.steeped(by: 0.5).cgColor
        ]
        frostA.startPoint = CGPoint(x: 0.1, y: 0.0)
        frostA.endPoint   = CGPoint(x: 0.9, y: 1.0)
        layer.addSublayer(frostA)

        frostB.colors = [
            PaletteKit.azureBeam.steeped(by: 0.7).withAlphaComponent(0.50).cgColor,
            UIColor.clear.cgColor,
            PaletteKit.neonRose.steeped(by: 0.8).withAlphaComponent(0.40).cgColor
        ]
        frostB.startPoint = CGPoint(x: 0.0, y: 1.0)
        frostB.endPoint   = CGPoint(x: 1.0, y: 0.0)
        frostB.compositingFilter = "screenBlendMode"
        layer.addSublayer(frostB)

        layer.addSublayer(starsLayer)
        configureStars()
    }

    private func configureStars() {
        let cell = CAEmitterCell()
        cell.birthRate = 1.4
        cell.lifetime = 14
        cell.velocity = 6
        cell.velocityRange = 4
        cell.scale = 0.04
        cell.scaleRange = 0.06
        cell.alphaSpeed = -0.06
        cell.color = UIColor.white.withAlphaComponent(0.68).cgColor
        cell.contents = makeDot().cgImage
        starsLayer.emitterCells = [cell]
        starsLayer.emitterShape = .rectangle
    }

    private func makeDot() -> UIImage {
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: 8, height: 8))
        return renderer.image { ctx in
            ctx.cgContext.setFillColor(UIColor.white.cgColor)
            ctx.cgContext.fillEllipse(in: CGRect(x: 0, y: 0, width: 8, height: 8))
        }
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        frostA.frame = bounds
        frostB.frame = bounds
        starsLayer.frame = bounds
        starsLayer.emitterPosition = CGPoint(x: bounds.midX, y: -10)
        starsLayer.emitterSize = CGSize(width: bounds.width, height: 1)
    }

    func quicken() {
        let drift = CABasicAnimation(keyPath: "colors")
        drift.fromValue = frostB.colors
        drift.toValue = [
            PaletteKit.neonRose.steeped(by: 0.7).withAlphaComponent(0.50).cgColor,
            UIColor.clear.cgColor,
            PaletteKit.azureBeam.steeped(by: 0.8).withAlphaComponent(0.40).cgColor
        ]
        drift.duration = 6
        drift.autoreverses = true
        drift.repeatCount = .infinity
        frostB.add(drift, forKey: "tide")
    }
}
