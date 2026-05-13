//
//  FillBar.swift
//  Oribit
//

import UIKit

final class FillBar: UIView {

    private let trough = CAShapeLayer()
    private let crest = CAGradientLayer()
    private let cap = CAShapeLayer()
    private var ratio: CGFloat = 0

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) { fatalError() }

    private func setup() {
        layer.addSublayer(trough)
        layer.addSublayer(crest)
        crest.mask = cap
        crest.colors = [
            PaletteKit.verdant.cgColor,
            PaletteKit.saffron.cgColor,
            PaletteKit.warning.cgColor
        ]
        crest.startPoint = CGPoint(x: 0, y: 0.5)
        crest.endPoint   = CGPoint(x: 1, y: 0.5)
        trough.fillColor = PaletteKit.dusk.cgColor
        cap.fillColor = UIColor.black.cgColor
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        let r = bounds.height / 2
        let path = UIBezierPath(roundedRect: bounds, cornerRadius: r)
        trough.path = path.cgPath
        crest.frame = bounds
        redrawCap(animated: false)
    }

    func render(ratio newRatio: CGFloat, animated: Bool = true) {
        ratio = max(0, min(1, newRatio))
        redrawCap(animated: animated)
    }

    private func redrawCap(animated: Bool) {
        let r = bounds.height / 2
        let width = bounds.width * ratio
        let path = UIBezierPath(
            roundedRect: CGRect(x: 0, y: 0, width: width, height: bounds.height),
            cornerRadius: r
        ).cgPath
        if animated {
            CATransaction.begin()
            CATransaction.setAnimationDuration(0.18)
            cap.path = path
            CATransaction.commit()
        } else {
            cap.path = path
        }
    }
}
