// BoardScene.swift
// Oribit
//
// SKScene subclass that owns the full orbital game loop.
// Delegates physics to GameBoard, scoring to ScoreEngine, and effects to FXRenderer.

import UIKit
import SpriteKit

protocol BoardSceneOutput: AnyObject {
    func gameplayScene(didUpdate score: Int, combo: Int, stress: CGFloat)
    func gameplaySceneDidBust(score: Int, combo: Int)
    func gameplayScene(didMeld kind: MatchType, at point: CGPoint)
}

final class BoardScene: SKScene {

    weak var output: BoardSceneOutput? {
        didSet { dispatcher.output = output }
    }

    private let profile: GameConfig
    private let feedback: HapticAudioKit
    private let board = GameBoard()
    private let ruleEngine = ScoreEngine()
    private let cadence: SpawnTimer
    private let loop: LoopDriver
    private let effects = FXRenderer()
    private let input: InputHandler
    private let gameOverPolicy: EndCondition
    private let dispatcher = StateRelay()
    private let meldResolutionCoordinator: MatchHandler
    private let bootstrapper = SceneSetup()

    private let sweepers = SKNode()
    private let fxLayer = SKNode()

    private var halted = false
    private var concluded = false

    init(size: CGSize, profile: GameConfig, feedback: HapticAudioKit) {
        self.profile = profile
        self.feedback = feedback
        self.cadence = SpawnTimer(profile: profile)
        self.loop = LoopDriver(cadence: cadence)
        self.input = InputHandler(board: board)
        self.gameOverPolicy = EndCondition(profile: profile)
        self.meldResolutionCoordinator = MatchHandler(dispatcher: dispatcher, effects: effects)
        super.init(size: size)
    }

    required init?(coder: NSCoder) { fatalError() }

    override func didMove(to view: SKView) {
        bootstrapper.bootstrap(scene: self, sweepers: sweepers, effectsLayer: fxLayer)
        relayoutBoard()
        broadcast()
    }

    override func didChangeSize(_ oldSize: CGSize) {
        super.didChangeSize(oldSize)
        guard size.width > 1 else { return }
        relayoutBoard()
    }

    override func update(_ currentTime: TimeInterval) {
        guard !halted, !concluded else { return }
        let snapshot = loop.advance(currentTime: currentTime)

        board.revolve(dt: snapshot.deltaTime)

        if snapshot.shouldSpawn {
            spawnGlyph()
            loop.recordSpawn(at: currentTime)
        }

        if snapshot.shouldFlipLane {
            board.reverseRandomLane()
        }

        board.sweepIdle(dt: snapshot.deltaTime)
        evaluateMelds()
        meterStress()
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard !halted, !concluded, let touch = touches.first else { return }
        let point = touch.location(in: self)
        guard let chip = input.pickChip(at: point) else { return }
        promote(chip)
    }

    func suspend() {
        halted = true
        view?.isPaused = true
    }

    func resume() {
        halted = false
        view?.isPaused = false
        loop.reset()
    }

    private func relayoutBoard() {
        bootstrapper.relayoutBoard(board, in: sweepers, sceneSize: size, profile: profile)
    }

    private func spawnGlyph() {
        let glyph = TileFactory.random(stage: Int(loop.elapsed))
        guard let chip = board.spawnGlyph(glyph, in: self) else { return }
        effects.renderSpawnEffect(for: glyph, at: chip.position, chipSide: board.chipSide, in: self)
    }

    private func promote(_ chip: TileNode) {
        switch input.promote(chip) { [weak self] in
            self?.evaluateMelds()
        } {
        case .ignored:
            return
        case let .rejected(chip):
            effects.jiggle(chip)
            feedback.hapticPlayer.playImpact(.feather)
        case .promoted:
            feedback.hapticPlayer.playImpact(.ripple)
            feedback.soundEffectPlayer.play(.laneShift)
        }
    }

    private func evaluateMelds() {
        let result = ruleEngine.evaluateMelds(on: board.lanes)

        for resolution in result.resolutions {
            dispatchMeld(resolution)
        }

        if let update = result.update {
            broadcast()
            feedback.soundEffectPlayer.play(.combo)
            feedback.hapticPlayer.playImpact(.jolt)
            if update.combo >= 3 { ignite() }
        }
    }

    private func dispatchMeld(_ resolution: MatchEvent) {
        meldResolutionCoordinator.resolve(resolution, in: self)
    }

    private func ignite() {
        board.throbAllLanes()
        effects.renderIgnition(at: board.center, in: self)
    }

    private func meterStress() {
        let ratio = board.density()
        let state = gameOverPolicy.evaluate(stress: ratio)
        if state.shouldConclude { conclude() }
        dispatcher.dispatchUpdate(score: ruleEngine.score, combo: ruleEngine.combo, stress: state.stress)
    }

    private func broadcast() {
        dispatcher.dispatchUpdate(score: ruleEngine.score, combo: ruleEngine.combo, stress: board.density())
    }

    private func conclude() {
        guard !concluded else { return }
        concluded = true
        feedback.hapticPlayer.playNotification(success: false)
        dispatcher.dispatchBust(score: ruleEngine.score, combo: ruleEngine.hottestCombo)
        effects.renderBust(at: board.center, in: self)
    }
}
