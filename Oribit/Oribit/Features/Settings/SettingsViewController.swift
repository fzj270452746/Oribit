//
//  SettingsViewController.swift
//  Oribit
//
//  Settings screen.
//

import UIKit

final class SettingsViewController: UIViewController {

    private let settingsStore: PrefsStore
    private let statsStore: RecordStore
    private let feedback: HapticAudioKit

    private let backdrop = StarfieldView()
    private let headline = UILabel()
    private let closeButton = UIButton(type: .system)
    private let panel = UIView()
    private lazy var melodyToggle = SwitchRow(label: "Sound Effects", on: settingsStore.isSoundEnabled, feedback: feedback)
    private lazy var tactileToggle = SwitchRow(label: "Haptics", on: settingsStore.isHapticsEnabled, feedback: feedback)
    private lazy var resetButton = ActionButton(label: "Reset Records", tone: .danger, feedback: feedback)

    init(settingsStore: PrefsStore, statsStore: RecordStore, feedback: HapticAudioKit) {
        self.settingsStore = settingsStore
        self.statsStore = statsStore
        self.feedback = feedback
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError() }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = PaletteKit.abyss
        backdrop.pinAround(in: view)

        compose()

        melodyToggle.onFlip = { [weak self] in self?.settingsStore.isSoundEnabled = $0 }
        tactileToggle.onFlip = { [weak self] in self?.settingsStore.isHapticsEnabled = $0 }
        resetButton.bind { [weak self] in self?.confirmReset() }
    }

    override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }

    private func compose() {
        headline.text = "Settings"
        headline.font = .systemFont(ofSize: 24, weight: .heavy)
        headline.textColor = .white
        headline.textAlignment = .center
        headline.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(headline)

        closeButton.setImage(UIImage(systemName: "chevron.left.circle.fill"), for: .normal)
        closeButton.tintColor = PaletteKit.dimParchment
        closeButton.translatesAutoresizingMaskIntoConstraints = false
        closeButton.addTarget(self, action: #selector(close), for: .touchUpInside)
        view.addSubview(closeButton)

        panel.translatesAutoresizingMaskIntoConstraints = false
        panel.backgroundColor = PaletteKit.twilight
        panel.layer.cornerRadius = 22
        panel.layer.cornerCurve = .continuous
        panel.layer.borderColor = PaletteKit.azureBeam.withAlphaComponent(0.30).cgColor
        panel.layer.borderWidth = 1
        view.addSubview(panel)

        let stack = UIStackView(arrangedSubviews: [melodyToggle, separator(), tactileToggle, separator(), resetButton])
        stack.axis = .vertical
        stack.spacing = 14
        stack.translatesAutoresizingMaskIntoConstraints = false
        panel.addSubview(stack)

        resetButton.heightAnchor.constraint(equalToConstant: 48).isActive = true

        let safe = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            closeButton.topAnchor.constraint(equalTo: safe.topAnchor, constant: 8),
            closeButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            closeButton.widthAnchor.constraint(equalToConstant: 36),
            closeButton.heightAnchor.constraint(equalToConstant: 36),

            headline.centerYAnchor.constraint(equalTo: closeButton.centerYAnchor),
            headline.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            panel.topAnchor.constraint(equalTo: closeButton.bottomAnchor, constant: 18),
            panel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 22),
            panel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -22),

            stack.topAnchor.constraint(equalTo: panel.topAnchor, constant: 18),
            stack.leadingAnchor.constraint(equalTo: panel.leadingAnchor, constant: 18),
            stack.trailingAnchor.constraint(equalTo: panel.trailingAnchor, constant: -18),
            stack.bottomAnchor.constraint(equalTo: panel.bottomAnchor, constant: -18)
        ])
    }

    private func separator() -> UIView {
        let line = UIView()
        line.backgroundColor = PaletteKit.dusk
        line.heightAnchor.constraint(equalToConstant: 1).isActive = true
        return line
    }

    @objc private func close() { dismiss(animated: true) }

    private func confirmReset() {
        let panel = AlertPanel(
            title: "Reset Records?",
            body: "All best scores and run counts will be cleared. This can't be undone.",
            choices: [
                AlertAction(label: "Cancel", tone: .ghost, action: { }),
                AlertAction(label: "Wipe", tone: .danger, action: { [weak self] in self?.wipeRecords() })
            ]
        )
        panel.unveil(in: view)
    }

    private func wipeRecords() {
        statsStore.reset()
        feedback.hapticPlayer.playNotification(success: true)
    }
}
