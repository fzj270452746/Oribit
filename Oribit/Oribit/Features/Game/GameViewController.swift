//
//  GameViewController.swift
//  Oribit
//
//  Hosts the SpriteKit gameplay scene and HUD.
//

import UIKit
import SpriteKit

final class GameViewController: UIViewController, BoardSceneOutput {

    var onQuitRequested: (() -> Void)?

    private let session: PlaySession
    private let sceneFactory: BoardSceneBuilding
    private let feedback: HapticAudioKit

    private let backdrop = StarfieldView()
    private let arena = SKView()
    private let scoreBadge = StatBadge(title: "Score", accent: PaletteKit.saffron)
    private let comboBadge = StatBadge(title: "Combo", accent: PaletteKit.neonRose)
    private let stressGauge = FillBar()
    private let stressCaption = UILabel()
    private let pauseButton = UIButton(type: .system)
    private let modeChip = UILabel()
    private let coachLabel = UILabel()

    private weak var gameplayScene: BoardScene?

    init(session: PlaySession, sceneFactory: BoardSceneBuilding, feedback: HapticAudioKit) {
        self.session = session
        self.sceneFactory = sceneFactory
        self.feedback = feedback
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError() }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = PaletteKit.abyss
        backdrop.pinAround(in: view)
        compose()
        prepareScene()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        if session.consumeFirstRunGuideEligibility() {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) { [weak self] in
                self?.surfaceTipsheet()
            }
        }
    }

    override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }

    private func compose() {
        let safe = view.safeAreaLayoutGuide

        modeChip.text = session.profile.mode.caption.uppercased()
        modeChip.textColor = PaletteKit.azureBeam
        modeChip.font = .systemFont(ofSize: 11, weight: .heavy)
        modeChip.textAlignment = .center
        modeChip.translatesAutoresizingMaskIntoConstraints = false
        modeChip.layer.borderColor = PaletteKit.azureBeam.withAlphaComponent(0.6).cgColor
        modeChip.layer.borderWidth = 1
        modeChip.layer.cornerRadius = 10
        modeChip.layer.masksToBounds = true
        view.addSubview(modeChip)

        let pauseImg = UIImage(systemName: "pause.circle.fill")
        pauseButton.setImage(pauseImg, for: .normal)
        pauseButton.tintColor = .white
        pauseButton.translatesAutoresizingMaskIntoConstraints = false
        pauseButton.addTarget(self, action: #selector(pauseTapped), for: .touchUpInside)
        view.addSubview(pauseButton)

        let badges = UIStackView(arrangedSubviews: [scoreBadge, comboBadge])
        badges.axis = .horizontal
        badges.distribution = .fillEqually
        badges.spacing = 12
        badges.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(badges)

        stressCaption.text = "PRESSURE"
        stressCaption.textColor = PaletteKit.dimParchment
        stressCaption.font = .systemFont(ofSize: 10, weight: .heavy)
        stressCaption.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stressCaption)

        stressGauge.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stressGauge)

        arena.translatesAutoresizingMaskIntoConstraints = false
        arena.backgroundColor = .clear
        arena.allowsTransparency = true
        arena.isOpaque = false
        view.addSubview(arena)

        NSLayoutConstraint.activate([
            modeChip.topAnchor.constraint(equalTo: safe.topAnchor, constant: 8),
            modeChip.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            modeChip.widthAnchor.constraint(equalToConstant: 90),
            modeChip.heightAnchor.constraint(equalToConstant: 22),

            pauseButton.topAnchor.constraint(equalTo: safe.topAnchor, constant: 6),
            pauseButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            pauseButton.widthAnchor.constraint(equalToConstant: 36),
            pauseButton.heightAnchor.constraint(equalToConstant: 36),

            badges.topAnchor.constraint(equalTo: modeChip.bottomAnchor, constant: 12),
            badges.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 18),
            badges.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -18),
            badges.heightAnchor.constraint(equalToConstant: 56),

            stressCaption.topAnchor.constraint(equalTo: badges.bottomAnchor, constant: 14),
            stressCaption.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 22),

            stressGauge.topAnchor.constraint(equalTo: stressCaption.bottomAnchor, constant: 4),
            stressGauge.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 22),
            stressGauge.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -22),
            stressGauge.heightAnchor.constraint(equalToConstant: 8),

            arena.topAnchor.constraint(equalTo: stressGauge.bottomAnchor, constant: 4),
            arena.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            arena.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            arena.bottomAnchor.constraint(equalTo: safe.bottomAnchor, constant: -10),
        ])

        coachLabel.text = "Gather 3 of a kind or a same-suit run on one lane to clear"
        coachLabel.textColor = PaletteKit.azureBeam
        coachLabel.font = .systemFont(ofSize: 12, weight: .semibold)
        coachLabel.textAlignment = .center
        coachLabel.adjustsFontSizeToFitWidth = true
        coachLabel.minimumScaleFactor = 0.7
        coachLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(coachLabel)
        NSLayoutConstraint.activate([
            coachLabel.bottomAnchor.constraint(equalTo: safe.bottomAnchor, constant: -12),
            coachLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            coachLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24)
        ])
    }

    private func prepareScene() {
        view.layoutIfNeeded()
        let scene = sceneFactory.makeScene(for: session, size: arena.bounds.size, output: self)
        arena.presentScene(scene)
        arena.ignoresSiblingOrder = true
        gameplayScene = scene
    }

    @objc private func pauseTapped() {
        guard let scene = gameplayScene else { return }
        scene.suspend()
        let panel = AlertPanel(
            title: "Paused",
            body: "Take a breath. Lanes are waiting for your call.",
            choices: [
                AlertAction(label: "Resume", tone: .brand, action: { [weak self] in self?.gameplayScene?.resume() }),
                AlertAction(label: "Restart", tone: .ghost, action: { [weak self] in self?.restart() }),
                AlertAction(label: "Quit to Home", tone: .danger, action: { [weak self] in self?.requestQuit() }),
            ]
        )
        panel.unveil(in: view)
    }

    private func restart() {
        let scene = sceneFactory.makeScene(for: session, size: arena.bounds.size, output: self)
        arena.presentScene(scene)
        gameplayScene = scene
        session.resetProgress()
        render(snapshot: session.snapshot)
    }

    private func requestQuit() {
        onQuitRequested?()
    }

    private func surfaceTipsheet() {
        let panel = AlertPanel(
                title: "How to Orbit",
                body: "Tap a tile to cycle it through the rings. Line up matching tiles or runs to clear them. Don't let the lanes overflow.",
                choices: [
                AlertAction(label: "Got it", tone: .brand, action: { [weak self] in self?.gameplayScene?.resume() }),
            ]
        )
        gameplayScene?.suspend()
        panel.unveil(in: view)
    }

    // MARK: - BoardSceneOutput

    func gameplayScene(didUpdate score: Int, combo: Int, stress: CGFloat) {
        session.updateSnapshot(score: score, combo: combo, stress: stress)
        render(snapshot: session.snapshot)
    }

    private func render(snapshot: ScoreState) {
        scoreBadge.render(snapshot.score)
        comboBadge.render(snapshot.combo)
        stressGauge.render(ratio: snapshot.stress)
    }

    func gameplaySceneDidBust(score: Int, combo: Int) {
        session.recordOutcome(score: score, combo: combo)
        scoreBadge.render(score)
        comboBadge.render(combo)
        let panel = AlertPanel(
            title: "Lanes Overloaded",
            body: "Final score \(score) • Best combo \(combo)",
            choices: [
                AlertAction(label: "Try Again", tone: .brand, action: { [weak self] in self?.restart() }),
                AlertAction(label: "Back Home", tone: .ghost, action: { [weak self] in self?.requestQuit() }),
            ]
        )
        panel.unveil(in: view)
    }

    func gameplayScene(didMeld kind: MatchType, at point: CGPoint) {
        if kind != .pair { comboBadge.pulse() }
        scoreBadge.pulse()
    }
}
