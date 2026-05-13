//
//  HowToPlayViewController.swift
//  Oribit
//
//  Tutorial and how-to-play screen.
//

import UIKit

final class HowToPlayViewController: UIViewController {

    private let veil = UIView()
    private let backdrop = StarfieldView()
    private let headline = UILabel()
    private let scroll = UIScrollView()
    private let pageStack = UIStackView()
    private let closeButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = PaletteKit.abyss
        backdrop.pinAround(in: view)

        headline.text = "How to Orbit"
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

        scroll.translatesAutoresizingMaskIntoConstraints = false
        scroll.alwaysBounceVertical = true
        scroll.showsVerticalScrollIndicator = false
        view.addSubview(scroll)

        pageStack.axis = .vertical
        pageStack.spacing = 14
        pageStack.translatesAutoresizingMaskIntoConstraints = false
        scroll.addSubview(pageStack)

        let safe = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            closeButton.topAnchor.constraint(equalTo: safe.topAnchor, constant: 8),
            closeButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            closeButton.widthAnchor.constraint(equalToConstant: 36),
            closeButton.heightAnchor.constraint(equalToConstant: 36),

            headline.centerYAnchor.constraint(equalTo: closeButton.centerYAnchor),
            headline.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            scroll.topAnchor.constraint(equalTo: closeButton.bottomAnchor, constant: 12),
            scroll.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 22),
            scroll.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -22),
            scroll.bottomAnchor.constraint(equalTo: safe.bottomAnchor, constant: -14),

            pageStack.topAnchor.constraint(equalTo: scroll.topAnchor),
            pageStack.leadingAnchor.constraint(equalTo: scroll.leadingAnchor),
            pageStack.trailingAnchor.constraint(equalTo: scroll.trailingAnchor),
            pageStack.bottomAnchor.constraint(equalTo: scroll.bottomAnchor),
            pageStack.widthAnchor.constraint(equalTo: scroll.widthAnchor)
        ])

        addCard("Living Lanes", "Three concentric orbits spin in alternating directions. Tiles enter automatically and float along their lane forever.")
        addCard("Tap to Shift", "Tap a tile to cycle it through the rings. From the outer lane it moves inward, then wraps back out from the center.")
        addCard("Form Combos", "Three identical tiles form a Trio. Three sequential numbers in one suit form a Run. Both clear instantly.")
        addCard("Pressure Bar", "Lanes have capacity. If too many tiles pile up, you'll bust. Clear melds to relieve density.")
        addCard("Combo Surge", "Chain three or more melds without a gap to ignite the orbit and earn higher multipliers.")
        addCard("Chaos & Speed", "Some modes flip lane direction or accelerate the cadence. Adapt or perish.")
    }

    private func addCard(_ heading: String, _ body: String) {
        let card = UIView()
        card.translatesAutoresizingMaskIntoConstraints = false
        card.backgroundColor = PaletteKit.twilight
        card.layer.cornerRadius = 18
        card.layer.cornerCurve = .continuous
        card.layer.borderColor = PaletteKit.azureBeam.withAlphaComponent(0.30).cgColor
        card.layer.borderWidth = 1

        let h = UILabel()
        h.text = heading
        h.textColor = PaletteKit.neonMint
        h.font = .systemFont(ofSize: 16, weight: .heavy)

        let b = UILabel()
        b.text = body
        b.textColor = PaletteKit.parchment
        b.font = .systemFont(ofSize: 14, weight: .regular)
        b.numberOfLines = 0

        let col = UIStackView(arrangedSubviews: [h, b])
        col.axis = .vertical
        col.spacing = 6
        col.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(col)
        NSLayoutConstraint.activate([
            col.topAnchor.constraint(equalTo: card.topAnchor, constant: 16),
            col.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
            col.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -16),
            col.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -16)
        ])

        pageStack.addArrangedSubview(card)
    }

    @objc private func close() { dismiss(animated: true) }

    override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }
}
