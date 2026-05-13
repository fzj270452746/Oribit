//
//  SwitchRow.swift
//  Oribit
//

import UIKit

final class SwitchRow: UIView {

    private let title = UILabel()
    private let knob = UIView()
    private let trough = UIView()
    private let nipple = UIView()
    private let feedback: HapticAudioKit?
    private(set) var isOn = false
    var onFlip: ((Bool) -> Void)?

    init(label: String, on: Bool, feedback: HapticAudioKit? = nil) {
        self.feedback = feedback
        super.init(frame: .zero)
        title.text = label
        isOn = on
        forge()
        rerender(animated: false)
    }

    required init?(coder: NSCoder) { fatalError() }

    private func forge() {
        title.textColor = PaletteKit.parchment
        title.font = .systemFont(ofSize: 16, weight: .semibold)

        trough.layer.cornerRadius = 16
        trough.translatesAutoresizingMaskIntoConstraints = false

        nipple.backgroundColor = .white
        nipple.layer.cornerRadius = 13
        nipple.layer.shadowColor = UIColor.black.cgColor
        nipple.layer.shadowOpacity = 0.22
        nipple.layer.shadowRadius = 4
        nipple.layer.shadowOffset = CGSize(width: 0, height: 2)
        nipple.translatesAutoresizingMaskIntoConstraints = false

        addSubview(title)
        addSubview(trough)
        trough.addSubview(nipple)
        title.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            title.leadingAnchor.constraint(equalTo: leadingAnchor),
            title.centerYAnchor.constraint(equalTo: centerYAnchor),
            trough.trailingAnchor.constraint(equalTo: trailingAnchor),
            trough.centerYAnchor.constraint(equalTo: centerYAnchor),
            trough.widthAnchor.constraint(equalToConstant: 56),
            trough.heightAnchor.constraint(equalToConstant: 32),
            nipple.widthAnchor.constraint(equalToConstant: 26),
            nipple.heightAnchor.constraint(equalToConstant: 26),
            nipple.centerYAnchor.constraint(equalTo: trough.centerYAnchor)
        ])
        heightAnchor.constraint(equalToConstant: 44).isActive = true

        let tap = UITapGestureRecognizer(target: self, action: #selector(flip))
        addGestureRecognizer(tap)
    }

    @objc private func flip() {
        isOn.toggle()
        rerender(animated: true)
        feedback?.hapticPlayer.playImpact(.feather)
        onFlip?(isOn)
    }

    private var nippleX: NSLayoutConstraint?

    private func rerender(animated: Bool) {
        let block = {
            self.trough.backgroundColor = self.isOn ? PaletteKit.neonMint : PaletteKit.muted.steeped(by: 0.4)
            self.nipple.center.x = self.isOn ? self.trough.bounds.width - 16 : 16
        }
        if animated {
            UIView.animate(withDuration: 0.22, delay: 0, options: [.curveEaseOut], animations: block)
        } else {
            block()
        }
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        rerender(animated: false)
    }
}
