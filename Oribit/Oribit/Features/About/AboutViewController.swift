//
//  AboutViewController.swift
//  Oribit
//
//  Credits and app information screen.
//

import UIKit

final class AboutViewController: UIViewController {

    private let backdrop = StarfieldView()
    private let closeButton = UIButton(type: .system)
    private let headline = UILabel()
    private let blurb = UILabel()
    private let version = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = PaletteKit.abyss
        backdrop.pinAround(in: view)
        compose()
    }

    override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }

    private func compose() {
        closeButton.setImage(UIImage(systemName: "chevron.left.circle.fill"), for: .normal)
        closeButton.tintColor = PaletteKit.dimParchment
        closeButton.translatesAutoresizingMaskIntoConstraints = false
        closeButton.addTarget(self, action: #selector(close), for: .touchUpInside)
        view.addSubview(closeButton)

        headline.text = "Oribit"
        headline.font = .systemFont(ofSize: 44, weight: .black)
        headline.textColor = .white
        headline.textAlignment = .center
        headline.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(headline)

        blurb.text = "A spinning-lane arcade puzzle. Tap lanes, align tiles, ignite combos. Inspired by momentum and flow."
        blurb.textColor = PaletteKit.dimParchment
        blurb.font = .systemFont(ofSize: 15, weight: .medium)
        blurb.textAlignment = .center
        blurb.numberOfLines = 0
        blurb.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(blurb)

        let infoDict = Bundle.main.infoDictionary
        let ver = infoDict?["CFBundleShortVersionString"] as? String ?? "1.0"
        let build = infoDict?["CFBundleVersion"] as? String ?? "1"
        version.text = "Version \(ver) (\(build))"
        version.textColor = PaletteKit.muted
        version.font = .systemFont(ofSize: 12, weight: .medium)
        version.textAlignment = .center
        version.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(version)

        let safe = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            closeButton.topAnchor.constraint(equalTo: safe.topAnchor, constant: 8),
            closeButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            closeButton.widthAnchor.constraint(equalToConstant: 36),
            closeButton.heightAnchor.constraint(equalToConstant: 36),

            headline.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            headline.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -40),

            blurb.topAnchor.constraint(equalTo: headline.bottomAnchor, constant: 20),
            blurb.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            blurb.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32),

            version.bottomAnchor.constraint(equalTo: safe.bottomAnchor, constant: -22),
            version.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    @objc private func close() { dismiss(animated: true) }
}
