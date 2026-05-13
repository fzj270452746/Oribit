//
//  StatBadge.swift
//  Oribit
//

import UIKit

final class StatBadge: UIView {

    private let title = UILabel()
    private let amount = UILabel()
    private let glow = CAGradientLayer()

    init(title: String, accent: UIColor) {
        super.init(frame: .zero)
        self.title.text = title.uppercased()
        forge(accent: accent)
    }

    required init?(coder: NSCoder) { fatalError() }

    private func forge(accent: UIColor) {
        layer.addSublayer(glow)
        glow.colors = [
            accent.withAlphaComponent(0.4).cgColor,
            accent.withAlphaComponent(0.05).cgColor
        ]
        glow.startPoint = CGPoint(x: 0, y: 0)
        glow.endPoint   = CGPoint(x: 1, y: 1)

        layer.borderColor = accent.withAlphaComponent(0.50).cgColor
        layer.borderWidth = 1.0

        title.textColor = PaletteKit.dimParchment
        title.font = .systemFont(ofSize: 10, weight: .semibold)
        title.textAlignment = .center

        amount.textColor = .white
        amount.font = .monospacedDigitSystemFont(ofSize: LayoutMetrics.scaled(20), weight: .heavy)
        amount.textAlignment = .center
        amount.text = "0"

        let stack = UIStackView(arrangedSubviews: [title, amount])
        stack.axis = .vertical
        stack.spacing = 2
        stack.alignment = .center
        stack.pinAround(in: self, padding: 6)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        glow.frame = bounds
        let r = min(bounds.height / 2, 18)
        layer.cornerRadius = r
        glow.cornerRadius = r
    }

    func render(_ value: Int) {
        amount.text = "\(value)"
    }

    func render(_ text: String) {
        amount.text = text
    }

    func pulse() {
        let pop = CASpringAnimation(keyPath: "transform.scale")
        pop.fromValue = 0.8
        pop.toValue = 1.0
        pop.damping = 6
        pop.duration = 0.4
        amount.layer.add(pop, forKey: "pulse")
    }
}
