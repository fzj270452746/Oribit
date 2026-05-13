//
//  ModePickerViewController.swift
//  Oribit
//
//  Mode picker screen.
//

import UIKit

final class ModeCard: UIControl {

    private let bg = CAGradientLayer()
    private let nameLbl = UILabel()
    private let blurbLbl = UILabel()
    let mode: GameMode

    init(mode: GameMode, accent: UIColor) {
        self.mode = mode
        super.init(frame: .zero)
        layer.cornerRadius = 16
        layer.cornerCurve = .continuous
        bg.colors = [accent.cgColor, accent.steeped(by: 0.5).cgColor]
        bg.startPoint = .zero
        bg.endPoint = CGPoint(x: 1, y: 1)
        bg.cornerRadius = 16
        layer.insertSublayer(bg, at: 0)

        nameLbl.text = mode.caption
        nameLbl.textColor = .white
        nameLbl.font = .systemFont(ofSize: 18, weight: .heavy)

        blurbLbl.text = mode.blurb
        blurbLbl.textColor = UIColor.white.withAlphaComponent(0.85)
        blurbLbl.font = .systemFont(ofSize: 12, weight: .medium)
        blurbLbl.numberOfLines = 1

        let column = UIStackView(arrangedSubviews: [nameLbl, blurbLbl])
        column.axis = .vertical
        column.spacing = 2
        column.translatesAutoresizingMaskIntoConstraints = false
        addSubview(column)

        let arrow = UIImageView(image: UIImage(systemName: "chevron.right"))
        arrow.tintColor = .white
        arrow.translatesAutoresizingMaskIntoConstraints = false
        addSubview(arrow)

        NSLayoutConstraint.activate([
            column.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            column.centerYAnchor.constraint(equalTo: centerYAnchor),
            column.trailingAnchor.constraint(lessThanOrEqualTo: arrow.leadingAnchor, constant: -8),
            arrow.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            arrow.centerYAnchor.constraint(equalTo: centerYAnchor),
            arrow.widthAnchor.constraint(equalToConstant: 14),
            arrow.heightAnchor.constraint(equalToConstant: 14),
            heightAnchor.constraint(equalToConstant: 64)
        ])
    }

    required init?(coder: NSCoder) { fatalError() }

    override func layoutSubviews() {
        super.layoutSubviews()
        bg.frame = bounds
    }
}

final class ModePickerViewController: UIViewController {

    var onPick: ((GameMode) -> Void)?

    private let feedback: HapticAudioKit

    private let veil = UIView()
    private let panel = UIView()
    private let headline = UILabel()
    private let stack = UIStackView()
    private let dismissButton = UIButton(type: .system)

    init(feedback: HapticAudioKit) {
        self.feedback = feedback
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError() }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .clear
        veil.backgroundColor = UIColor.black.withAlphaComponent(0.6)
        veil.pinAround(in: view)

        compose()
        animateIn()
    }

    private func compose() {
        panel.translatesAutoresizingMaskIntoConstraints = false
        panel.backgroundColor = PaletteKit.twilight
        panel.layer.cornerRadius = 26
        panel.layer.cornerCurve = .continuous
        panel.layer.borderColor = PaletteKit.azureBeam.withAlphaComponent(0.40).cgColor
        panel.layer.borderWidth = 1
        view.addSubview(panel)

        headline.text = "Choose Mode"
        headline.textColor = .white
        headline.font = .systemFont(ofSize: 22, weight: .heavy)
        headline.textAlignment = .center
        headline.translatesAutoresizingMaskIntoConstraints = false

        dismissButton.setImage(UIImage(systemName: "xmark.circle.fill"), for: .normal)
        dismissButton.tintColor = PaletteKit.dimParchment
        dismissButton.translatesAutoresizingMaskIntoConstraints = false
        dismissButton.addTarget(self, action: #selector(dismissTapped), for: .touchUpInside)

        stack.axis = .vertical
        stack.spacing = 10
        stack.alignment = .fill
        stack.translatesAutoresizingMaskIntoConstraints = false

        for mode in GameMode.allCases {
            let row = ModeCard(mode: mode, accent: tint(for: mode))
            row.addTarget(self, action: #selector(rowTapped(_:)), for: .touchUpInside)
            stack.addArrangedSubview(row)
        }

        panel.addSubview(headline)
        panel.addSubview(dismissButton)
        panel.addSubview(stack)

        NSLayoutConstraint.activate([
            panel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            panel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            panel.widthAnchor.constraint(equalToConstant: min(UIScreen.main.bounds.width - 36, 360)),

            headline.topAnchor.constraint(equalTo: panel.topAnchor, constant: 22),
            headline.centerXAnchor.constraint(equalTo: panel.centerXAnchor),

            dismissButton.topAnchor.constraint(equalTo: panel.topAnchor, constant: 14),
            dismissButton.trailingAnchor.constraint(equalTo: panel.trailingAnchor, constant: -14),
            dismissButton.widthAnchor.constraint(equalToConstant: 26),
            dismissButton.heightAnchor.constraint(equalToConstant: 26),

            stack.topAnchor.constraint(equalTo: headline.bottomAnchor, constant: 18),
            stack.leadingAnchor.constraint(equalTo: panel.leadingAnchor, constant: 18),
            stack.trailingAnchor.constraint(equalTo: panel.trailingAnchor, constant: -18),
            stack.bottomAnchor.constraint(equalTo: panel.bottomAnchor, constant: -22)
        ])
    }

    @objc private func rowTapped(_ sender: ModeCard) {
        feedback.hapticPlayer.playImpact(.feather)
        let mode = sender.mode
        dismiss(animated: true) { [weak self] in self?.onPick?(mode) }
    }

    private func tint(for mode: GameMode) -> UIColor {
        switch mode {
        case .classic: return PaletteKit.violet
        case .puzzle:  return PaletteKit.azureBeam
        case .chaos:   return PaletteKit.neonRose
        case .speed:   return PaletteKit.saffron
        case .zen:     return PaletteKit.verdant
        }
    }

    @objc private func dismissTapped() { dismiss(animated: true) }

    private func animateIn() {
        panel.alpha = 0
        panel.transform = CGAffineTransform(scaleX: 0.85, y: 0.85)
        UIView.animate(withDuration: 0.22) {
            self.panel.alpha = 1
            self.panel.transform = .identity
        }
    }
}
