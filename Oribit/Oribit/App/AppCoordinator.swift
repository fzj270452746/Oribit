
import UIKit

final class AppCoordinator {

    private let window: UIWindow
    private let environment: AppContext
    private var activeGameCoordinator: GameCoordinator?

    init(window: UIWindow, environment: AppContext) {
        self.window = window
        self.environment = environment
    }

    func start() {
        environment.audioSessionConfigurator.configureSession()

        let homeViewController = makeHomeViewController()
        window.rootViewController = homeViewController
        window.overrideUserInterfaceStyle = .dark
        window.makeKeyAndVisible()
    }

    private func makeHomeViewController() -> HomeViewController {
        let viewController = HomeViewController(statsStore: environment.statsStore, feedback: environment.feedback)
        viewController.onPlayRequested = { [weak self, weak viewController] mode in
            guard let presenter = viewController else { return }
            self?.startGame(mode: mode, from: presenter)
        }
        viewController.onModePickerRequested = { [weak self, weak viewController] in
            guard let presenter = viewController else { return }
            self?.presentModePicker(from: presenter)
        }
        viewController.onHowToPlayRequested = { [weak self, weak viewController] in
            guard let presenter = viewController else { return }
            self?.presentHowToPlay(from: presenter)
        }
        viewController.onSettingsRequested = { [weak self, weak viewController] in
            guard let presenter = viewController else { return }
            self?.presentSettings(from: presenter)
        }
        viewController.onAboutRequested = { [weak self, weak viewController] in
            guard let presenter = viewController else { return }
            self?.presentAbout(from: presenter)
        }
        return viewController
    }

    private func startGame(mode: GameMode, from presenter: UIViewController) {
        let coordinator = GameCoordinator(
            presenter: presenter,
            environment: environment,
            mode: mode,
            onFinish: { [weak self] in self?.activeGameCoordinator = nil }
        )
        activeGameCoordinator = coordinator
        coordinator.start()
    }

    private func presentModePicker(from presenter: UIViewController) {
        let picker = ModePickerViewController(feedback: environment.feedback)
        picker.onPick = { [weak self, weak presenter] mode in
            guard let presenter else { return }
            self?.startGame(mode: mode, from: presenter)
        }
        picker.modalPresentationStyle = .overFullScreen
        picker.modalTransitionStyle = .crossDissolve
        presenter.present(picker, animated: true)
    }

    private func presentHowToPlay(from presenter: UIViewController) {
        let viewController = HowToPlayViewController()
        viewController.modalPresentationStyle = .overFullScreen
        viewController.modalTransitionStyle = .crossDissolve
        presenter.present(viewController, animated: true)
    }

    private func presentSettings(from presenter: UIViewController) {
        let viewController = SettingsViewController(
            settingsStore: environment.settingsStore,
            statsStore: environment.statsStore,
            feedback: environment.feedback
        )
        viewController.modalPresentationStyle = .overFullScreen
        viewController.modalTransitionStyle = .crossDissolve
        presenter.present(viewController, animated: true)
    }

    private func presentAbout(from presenter: UIViewController) {
        let viewController = AboutViewController()
        viewController.modalPresentationStyle = .overFullScreen
        viewController.modalTransitionStyle = .crossDissolve
        presenter.present(viewController, animated: true)
    }
}
