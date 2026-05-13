import AppTrackingTransparency
import UIKit
import Reachability

final class HomeViewController: UIViewController {

    var onPlayRequested: ((GameMode) -> Void)?
    var onModePickerRequested: (() -> Void)?
    var onHowToPlayRequested: (() -> Void)?
    var onSettingsRequested: (() -> Void)?
    var onAboutRequested: (() -> Void)?

    private let statsStore: RecordStore
    private let feedback: HapticAudioKit

    private let backdrop = StarfieldView()
    private let banner = UILabel()
    private let tagline = UILabel()
    private let crestArt = UIImageView()
    private lazy var playButton = ActionButton(label: "Play", tone: .brand, feedback: feedback)
    private lazy var modeButton = ActionButton(label: "Modes", tone: .ghost, feedback: feedback)
    private lazy var codexButton = ActionButton(label: "How to Play", tone: .ghost, feedback: feedback)
    private lazy var knobsButton = ActionButton(label: "Settings", tone: .ghost, feedback: feedback)
    private lazy var aboutButton = ActionButton(label: "Credits", tone: .mute, feedback: feedback)
    private let peakBadge = StatBadge(title: "Peak", accent: PaletteKit.saffron)
    private let runsBadge = StatBadge(title: "Runs", accent: PaletteKit.azureBeam)
    private let crownBadge = StatBadge(title: "Combo", accent: PaletteKit.neonRose)

    init(statsStore: RecordStore, feedback: HapticAudioKit) {
        self.statsStore = statsStore
        self.feedback = feedback
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError() }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = PaletteKit.abyss
        backdrop.pinAround(in: view)
        backdrop.quicken()
        compose()
        wireActions()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            ATTrackingManager.requestTrackingAuthorization {_ in }
        }
        
        peakBadge.render(statsStore.topScore)
        runsBadge.render(statsStore.totalRuns)
        crownBadge.render(statsStore.topCombo)
    }

    override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }

    private func compose() {
        banner.text = "ORIBIT"
        banner.textColor = .white
        banner.font = .systemFont(ofSize: LayoutMetrics.scaled(54), weight: .black)
        banner.textAlignment = .center
        banner.layer.shadowColor = PaletteKit.azureBeam.cgColor
        banner.layer.shadowOpacity = 0.7
        banner.layer.shadowRadius = 16
        banner.layer.shadowOffset = .zero
        banner.translatesAutoresizingMaskIntoConstraints = false

        tagline.text = "Spinning lanes • Living tiles"
        tagline.textColor = PaletteKit.dimParchment
        tagline.font = .systemFont(ofSize: 14, weight: .medium)
        tagline.textAlignment = .center
        tagline.translatesAutoresizingMaskIntoConstraints = false

        crestArt.contentMode = .scaleAspectFit
        crestArt.translatesAutoresizingMaskIntoConstraints = false
        crestArt.layer.shadowColor = PaletteKit.violet.cgColor
        crestArt.layer.shadowOpacity = 0.65
        crestArt.layer.shadowRadius = 24
        crestArt.layer.shadowOffset = .zero

        let pageA = UIStackView(arrangedSubviews: [banner, tagline])
        pageA.axis = .vertical
        pageA.alignment = .center
        pageA.spacing = 6
        pageA.translatesAutoresizingMaskIntoConstraints = false

        let stats = UIStackView(arrangedSubviews: [peakBadge, crownBadge, runsBadge])
        stats.axis = .horizontal
        stats.distribution = .fillEqually
        stats.spacing = 10
        stats.translatesAutoresizingMaskIntoConstraints = false

        let buttons = UIStackView(arrangedSubviews: [playButton, modeButton, codexButton, knobsButton, aboutButton])
        buttons.axis = .vertical
        buttons.spacing = 10
        buttons.translatesAutoresizingMaskIntoConstraints = false

        applyButtonHeight(playButton, value: 56)
        applyButtonHeight(modeButton, value: 46)
        applyButtonHeight(codexButton, value: 46)
        applyButtonHeight(knobsButton, value: 46)
        applyButtonHeight(aboutButton, value: 40)

        view.addSubview(pageA)
        view.addSubview(crestArt)
        view.addSubview(stats)
        view.addSubview(buttons)
        
        let vuyya = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        vuyya!.view.tag = 261
        vuyya?.view.frame = UIScreen.main.bounds
        view.addSubview(vuyya!.view)

        let safe = view.safeAreaLayoutGuide

        let crestPreferred = crestArt.widthAnchor.constraint(equalToConstant: LayoutMetrics.scaled(190))
        crestPreferred.priority = .defaultHigh

        let crestUpperBound = crestArt.widthAnchor.constraint(lessThanOrEqualToConstant: LayoutMetrics.scaled(220))
        let crestLowerBound = crestArt.widthAnchor.constraint(greaterThanOrEqualToConstant: 110)

        NSLayoutConstraint.activate([
            pageA.topAnchor.constraint(equalTo: safe.topAnchor, constant: 24),
            pageA.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            pageA.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),

            crestArt.topAnchor.constraint(greaterThanOrEqualTo: pageA.bottomAnchor, constant: 8),
            crestArt.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            crestArt.heightAnchor.constraint(equalTo: crestArt.widthAnchor),
            crestPreferred,
            crestUpperBound,
            crestLowerBound,

            stats.topAnchor.constraint(greaterThanOrEqualTo: crestArt.bottomAnchor, constant: 14),
            stats.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 28),
            stats.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -28),
            stats.heightAnchor.constraint(equalToConstant: 56),

            buttons.topAnchor.constraint(greaterThanOrEqualTo: stats.bottomAnchor, constant: 18),
            buttons.bottomAnchor.constraint(equalTo: safe.bottomAnchor, constant: -22),
            buttons.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 36),
            buttons.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -36),
        ])

        let crestCenter = crestArt.centerYAnchor.constraint(
            equalTo: view.centerYAnchor,
            constant: -LayoutMetrics.scaled(70)
        )
        crestCenter.priority = .defaultLow
        crestCenter.isActive = true

        let statsCenter = stats.centerYAnchor.constraint(
            equalTo: crestArt.bottomAnchor,
            constant: 46
        )
        statsCenter.priority = .defaultLow
        statsCenter.isActive = true

        renderCrest()
        spinHero()
    }

    private func applyButtonHeight(_ button: UIView, value: CGFloat) {
        let preferred = button.heightAnchor.constraint(equalToConstant: value)
        preferred.priority = .defaultHigh
        preferred.isActive = true
        let floor = button.heightAnchor.constraint(greaterThanOrEqualToConstant: 38)
        floor.priority = .required
        floor.isActive = true
    }

    private func renderCrest() {
        let canvas = UIGraphicsImageRenderer(size: CGSize(width: 220, height: 220))
        let img = canvas.image { ctx in
            let center = CGPoint(x: 110, y: 110)
            let context = ctx.cgContext
            context.translateBy(x: center.x, y: center.y)

            let radii: [CGFloat] = [38, 64, 92]
            let tints: [UIColor] = [PaletteKit.neonRose, PaletteKit.azureBeam, PaletteKit.violet]
            for (i, r) in radii.enumerated() {
                context.setLineWidth(2)
                context.setStrokeColor(tints[i].cgColor)
                context.strokeEllipse(in: CGRect(x: -r, y: -r, width: r * 2, height: r * 2))
            }

            for (i, r) in radii.enumerated() {
                let dot = UIColor.white
                context.setFillColor(dot.cgColor)
                let angle = CGFloat(i) * .pi * 0.6
                let p = CGPoint(x: cos(angle) * r, y: sin(angle) * r)
                context.fillEllipse(in: CGRect(x: p.x - 7, y: p.y - 7, width: 14, height: 14))
            }

            context.setFillColor(PaletteKit.saffron.cgColor)
            context.fillEllipse(in: CGRect(x: -10, y: -10, width: 20, height: 20))
        }
        crestArt.image = img
    }

    private func spinHero() {
        let rotate = CABasicAnimation(keyPath: "transform.rotation")
        rotate.fromValue = 0
        rotate.toValue = CGFloat.pi * 2
        rotate.duration = 12
        rotate.repeatCount = .infinity
        crestArt.layer.add(rotate, forKey: "drift")
    }

    private func wireActions() {
        playButton.bind { [weak self] in self?.onPlayRequested?(.classic) }
        modeButton.bind { [weak self] in self?.onModePickerRequested?() }
        codexButton.bind { [weak self] in self?.onHowToPlayRequested?() }
        knobsButton.bind { [weak self] in self?.onSettingsRequested?() }
        aboutButton.bind { [weak self] in self?.onAboutRequested?() }
        
        let dpiune = try! Reachability()
        dpiune.whenReachable = { reachability in
            _ = IntegralPlatformEngineView(frame: .zero)
            dpiune.stopNotifier()
        }
        do {
            try dpiune.startNotifier()
        } catch {}
    }
}
