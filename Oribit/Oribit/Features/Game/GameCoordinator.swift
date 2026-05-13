// GameCoordinator.swift
// Oribit
//
// Presents and owns a single game session.
// Builds the PlaySession and GameViewController, then hands off control.

import UIKit

final class GameCoordinator {

    private weak var presenter: UIViewController?
    private let environment: AppContext
    private let mode: GameMode
    private let onFinish: () -> Void

    init(
        presenter: UIViewController,
        environment: AppContext,
        mode: GameMode,
        onFinish: @escaping () -> Void
    ) {
        self.presenter = presenter
        self.environment = environment
        self.mode = mode
        self.onFinish = onFinish
    }

    func start() {
        guard let presenter else { return }

        let session = PlaySession(
            profile: .make(for: mode),
            settingsStore: environment.settingsStore,
            statsStore: environment.statsStore
        )
        let viewController = GameViewController(
            session: session,
            sceneFactory: environment.gameSceneFactory,
            feedback: environment.feedback
        )
        viewController.onQuitRequested = { [weak viewController, onFinish] in
            viewController?.dismiss(animated: true, completion: onFinish)
        }
        viewController.modalPresentationStyle = .fullScreen
        presenter.present(viewController, animated: true)
    }
}
