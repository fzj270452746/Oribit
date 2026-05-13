//
//  ActionButton.swift
//  Oribit
//

import UIKit

enum ButtonVariant {
    case brand, ghost, danger, mute
}

final class ActionButton: UIControl {

    private let caption = UILabel()
    private let backdrop = CAGradientLayer()
    private let rim = CAShapeLayer()
    private let shine = CALayer()
    private var tone: ButtonVariant = .brand
    private var handler: (() -> Void)?
    private var feedback: HapticAudioKit?

    init(label: String, tone: ButtonVariant = .brand, feedback: HapticAudioKit? = nil, handler: (() -> Void)? = nil) {
        super.init(frame: .zero)
        self.tone = tone
        self.feedback = feedback
        self.handler = handler
        caption.text = label
        paint()
        addTarget(self, action: #selector(tapped), for: .touchUpInside)
        addTarget(self, action: #selector(pressed), for: [.touchDown])
        addTarget(self, action: #selector(released), for: [.touchUpInside, .touchUpOutside, .touchCancel])
    }

    required init?(coder: NSCoder) { fatalError() }

    private func paint() {
        layer.addSublayer(backdrop)
        layer.addSublayer(shine)
        layer.addSublayer(rim)
        rim.fillColor = UIColor.clear.cgColor
        rim.lineWidth = 1.4

        caption.textAlignment = .center
        caption.font = .systemFont(ofSize: LayoutMetrics.scaled(17), weight: .heavy)
        addSubview(caption)
        caption.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            caption.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 14),
            caption.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -14),
            caption.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])

        applyTone()
    }

    private func applyTone() {
        switch tone {
        case .brand:
            backdrop.colors = [PaletteKit.neonRose.cgColor, PaletteKit.violet.cgColor]
            caption.textColor = .white
            rim.strokeColor = UIColor.white.withAlphaComponent(0.30).cgColor
        case .ghost:
            backdrop.colors = [PaletteKit.twilight.cgColor, PaletteKit.dusk.cgColor]
            caption.textColor = PaletteKit.parchment
            rim.strokeColor = PaletteKit.azureBeam.withAlphaComponent(0.68).cgColor
        case .danger:
            backdrop.colors = [PaletteKit.warning.cgColor, PaletteKit.neonRose.cgColor]
            caption.textColor = .white
            rim.strokeColor = UIColor.white.withAlphaComponent(0.30).cgColor
        case .mute:
            backdrop.colors = [PaletteKit.muted.cgColor, PaletteKit.dusk.cgColor]
            caption.textColor = PaletteKit.dimParchment
            rim.strokeColor = PaletteKit.muted.cgColor
        }
        backdrop.startPoint = CGPoint(x: 0, y: 0)
        backdrop.endPoint   = CGPoint(x: 1, y: 1)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        backdrop.frame = bounds
        shine.frame = CGRect(x: 0, y: 0, width: bounds.width, height: bounds.height * 0.46)
        shine.backgroundColor = UIColor.white.withAlphaComponent(0.15).cgColor
        let radius = min(bounds.height / 2, 22)
        layer.cornerRadius = radius
        backdrop.cornerRadius = radius
        shine.cornerRadius = radius
        shine.masksToBounds = true
        rim.path = UIBezierPath(roundedRect: bounds.insetBy(dx: 0.75, dy: 0.75), cornerRadius: radius).cgPath
        if let first = backdrop.colors?.first {
            layer.shadowColor = (first as! CGColor)
        }
        layer.shadowOpacity = 0.45
        layer.shadowRadius = 10
        layer.shadowOffset = CGSize(width: 0, height: 6)
    }

    @objc private func pressed() {
        UIView.animate(withDuration: 0.08) {
            self.transform = CGAffineTransform(scaleX: 0.96, y: 0.96)
        }
    }

    @objc private func released() {
        UIView.animate(withDuration: 0.12) {
            self.transform = .identity
        }
    }

    @objc private func tapped() {
        feedback?.hapticPlayer.playImpact(.ripple)
        feedback?.soundEffectPlayer.play(.tap)
        handler?()
    }

    func bind(_ block: @escaping () -> Void) {
        handler = block
    }

    func bindFeedback(_ feedback: HapticAudioKit?) {
        self.feedback = feedback
    }
}
