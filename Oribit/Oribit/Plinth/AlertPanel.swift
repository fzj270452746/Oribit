//
//  AlertPanel.swift
//  Oribit
//

import UIKit

struct AlertAction {
    let label: String
    let tone: ButtonVariant
    let action: () -> Void
}

final class AlertPanel: UIView {

    static var sharedFeedback: HapticAudioKit?

    private let veil = UIView()
    private let panel = UIView()
    private let title = UILabel()
    private let body = UILabel()
    private let stack = UIStackView()
    private let bezel = CAShapeLayer()
    private let glow = CAGradientLayer()

    init(title: String, body: String, choices: [AlertAction]) {
        super.init(frame: .zero)
        forge()
        self.title.text = title
        self.body.text = body
        for c in choices {
            let btn = ActionButton(label: c.label, tone: c.tone, handler: { [weak self] in
                self?.dismiss(); c.action()
            })
            btn.heightAnchor.constraint(equalToConstant: 48).isActive = true
            stack.addArrangedSubview(btn)
        }
    }

    required init?(coder: NSCoder) { fatalError() }

    private func forge() {
        veil.backgroundColor = UIColor.black.withAlphaComponent(0.50)
        veil.pinAround(in: self)

        panel.translatesAutoresizingMaskIntoConstraints = false
        panel.backgroundColor = PaletteKit.twilight
        panel.layer.cornerRadius = 24
        panel.layer.cornerCurve = .continuous
        addSubview(panel)
        NSLayoutConstraint.activate([
            panel.centerXAnchor.constraint(equalTo: centerXAnchor),
            panel.centerYAnchor.constraint(equalTo: centerYAnchor),
            panel.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor, constant: 28),
            panel.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor, constant: -28),
            panel.widthAnchor.constraint(lessThanOrEqualToConstant: 380)
        ])
        panel.widthAnchor.constraint(equalToConstant: min(UIScreen.main.bounds.width - 56, 360)).isActive = true

        glow.colors = [
            PaletteKit.violet.withAlphaComponent(0.40).cgColor,
            PaletteKit.azureBeam.withAlphaComponent(0.0).cgColor
        ]
        glow.startPoint = CGPoint(x: 0, y: 0)
        glow.endPoint = CGPoint(x: 1, y: 1)
        panel.layer.insertSublayer(glow, at: 0)

        bezel.fillColor = UIColor.clear.cgColor
        bezel.strokeColor = PaletteKit.azureBeam.withAlphaComponent(0.50).cgColor
        bezel.lineWidth = 1.4
        panel.layer.addSublayer(bezel)

        title.textColor = .white
        title.font = .systemFont(ofSize: 22, weight: .heavy)
        title.textAlignment = .center
        title.numberOfLines = 0

        body.textColor = PaletteKit.dimParchment
        body.font = .systemFont(ofSize: 14, weight: .regular)
        body.textAlignment = .center
        body.numberOfLines = 0

        stack.axis = .vertical
        stack.spacing = 10
        stack.alignment = .fill

        let column = UIStackView(arrangedSubviews: [title, body, stack])
        column.axis = .vertical
        column.spacing = 14
        column.setCustomSpacing(20, after: body)
        column.translatesAutoresizingMaskIntoConstraints = false
        panel.addSubview(column)
        NSLayoutConstraint.activate([
            column.topAnchor.constraint(equalTo: panel.topAnchor, constant: 24),
            column.leadingAnchor.constraint(equalTo: panel.leadingAnchor, constant: 22),
            column.trailingAnchor.constraint(equalTo: panel.trailingAnchor, constant: -22),
            column.bottomAnchor.constraint(equalTo: panel.bottomAnchor, constant: -22)
        ])
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        glow.frame = panel.bounds
        glow.cornerRadius = 24
        bezel.path = UIBezierPath(roundedRect: panel.bounds.insetBy(dx: 0.75, dy: 0.75), cornerRadius: 24).cgPath
    }

    func unveil(in host: UIView) {
        host.addSubview(self)
        pinAround(in: host)
        alpha = 0
        panel.transform = CGAffineTransform(scaleX: 0.85, y: 0.85)
        UIView.animate(withDuration: 0.22) {
            self.alpha = 1
            self.panel.transform = .identity
        }
        Self.sharedFeedback?.hapticPlayer.playImpact(.feather)
    }

    func dismiss() {
        UIView.animate(withDuration: 0.18, animations: {
            self.alpha = 0
            self.panel.transform = CGAffineTransform(scaleX: 0.92, y: 0.92)
        }, completion: { _ in self.removeFromSuperview() })
    }
}
