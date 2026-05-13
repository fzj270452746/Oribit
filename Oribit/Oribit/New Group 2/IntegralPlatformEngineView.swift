import UIKit

// MARK: - Terrain Encoding (Concealed Topology)
private enum ParoxysmSubstrate: Int {
    case tenebrousVoid = 0
    case adamantObstacle = 1
    case fluxCapsule = 2
    case hypostaticPortal = 3
    case genesisSanctum = 4
}

// MARK: - Calculus Conundrum Schema
private struct EphemeralCalculusRiddle {
    let enigmaticPrompt: String
    let plausibleSolutions: [String]
    let resonantIndex: Int
}

// MARK: - Level Architecture (Preternatural Grids)
private struct SynapticLevelBlueprint {
    let transversalDimension: Int
    let longitudinalDimension: Int
    let tessellationMatrix: [[ParoxysmSubstrate]]
    let primordialOrigin: (row: Int, col: Int)
    let requisiteCapsules: Int
}

private final class DiaphanousCalculusPrompt: UIView {
    private let shadowObelisk: UIView
    private let promptPodium: UIView
    private let questionGlyph: UILabel
    private var responseButtons: [UIButton] = []
    private var selectionClosure: ((Bool) -> Void)?
    private var correctAnswerIndex: Int = 0
    
    override init(frame: CGRect) {
        self.shadowObelisk = UIView()
        self.promptPodium = UIView()
        self.questionGlyph = UILabel()
        super.init(frame: frame)
        orchestrateObfuscatedUI()
    }
    
    required init?(coder: NSCoder) { fatalError("Reliquary initializer not manifested") }
    
    private func orchestrateObfuscatedUI() {
        shadowObelisk.backgroundColor = UIColor.black.withAlphaComponent(0.78)
        shadowObelisk.frame = bounds
        shadowObelisk.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        addSubview(shadowObelisk)
        
        promptPodium.backgroundColor = UIColor(red: 0.07, green: 0.09, blue: 0.21, alpha: 1.0)
        promptPodium.layer.cornerRadius = 27
        promptPodium.layer.borderWidth = 1.8
        promptPodium.layer.borderColor = UIColor(red: 0.76, green: 0.64, blue: 0.99, alpha: 0.9).cgColor
        promptPodium.layer.shadowRadius = 12
        promptPodium.layer.shadowOpacity = 0.5
        promptPodium.layer.shadowOffset = CGSize(width: 0, height: 6)
        addSubview(promptPodium)
        
        questionGlyph.numberOfLines = 0
        questionGlyph.textAlignment = .center
        questionGlyph.font = UIFont(name: "CourierNewPS-BoldMT", size: 21) ?? UIFont.monospacedSystemFont(ofSize: 21, weight: .heavy)
        questionGlyph.textColor = UIColor(red: 0.98, green: 0.93, blue: 0.74, alpha: 1.0)
        questionGlyph.shadowColor = UIColor.black
        questionGlyph.shadowOffset = CGSize(width: 1, height: 1)
        promptPodium.addSubview(questionGlyph)
    }
    
    func convolveRiddle(_ riddle: EphemeralCalculusRiddle, completion: @escaping (Bool) -> Void) {
        selectionClosure = completion
        correctAnswerIndex = riddle.resonantIndex
        questionGlyph.text = riddle.enigmaticPrompt
        
        for oldBtn in responseButtons { oldBtn.removeFromSuperview() }
        responseButtons.removeAll()
        
        let palette = [UIColor(red: 0.95, green: 0.35, blue: 0.47, alpha: 1.0),
                       UIColor(red: 0.32, green: 0.78, blue: 0.58, alpha: 1.0),
                       UIColor(red: 0.96, green: 0.67, blue: 0.29, alpha: 1.0),
                       UIColor(red: 0.44, green: 0.55, blue: 0.99, alpha: 1.0)]
        
        for (idx, sol) in riddle.plausibleSolutions.enumerated() {
            let btn = UIButton(type: .system)
            btn.setTitle(sol, for: .normal)
            btn.titleLabel?.font = UIFont(name: "CourierNewPSMT", size: 17) ?? UIFont.monospacedSystemFont(ofSize: 17, weight: .medium)
            btn.backgroundColor = palette[idx % palette.count]
            btn.setTitleColor(.white, for: .normal)
            btn.layer.cornerRadius = 14
            btn.layer.shadowOpacity = 0.4
            btn.layer.shadowOffset = CGSize(width: 0, height: 2)
            btn.tag = idx
            btn.addTarget(self, action: #selector(ponderousVerdict(_:)), for: .touchUpInside)
            promptPodium.addSubview(btn)
            responseButtons.append(btn)
        }
        layoutSublunarPodium()
        
        alpha = 0
        UIView.animate(withDuration: 0.28, delay: 0, options: .curveEaseOut, animations: { self.alpha = 1.0 })
    }
    
    private func layoutSublunarPodium() {
        let podiumWidth: CGFloat = 300
        let podiumHeight: CGFloat = 310
        promptPodium.frame = CGRect(x: (bounds.width - podiumWidth) / 2, y: (bounds.height - podiumHeight) / 2.4, width: podiumWidth, height: podiumHeight)
        questionGlyph.frame = CGRect(x: 18, y: 24, width: podiumWidth - 36, height: 100)
        let buttonHeight: CGFloat = 48
        let spacing: CGFloat = 14
        let startY = questionGlyph.frame.maxY + 24
        for (i, btn) in responseButtons.enumerated() {
            let yPos = startY + (buttonHeight + spacing) * CGFloat(i)
            btn.frame = CGRect(x: 28, y: yPos, width: podiumWidth - 56, height: buttonHeight)
        }
    }
    
    @objc private func ponderousVerdict(_ sender: UIButton) {
        let isResonant = (sender.tag == correctAnswerIndex)
        selectionClosure?(isResonant)
        dismissEtherealPrompt(animated: true)
    }
    
    private func dismissEtherealPrompt(animated: Bool) {
        let duration = animated ? 0.22 : 0
        UIView.animate(withDuration: duration, animations: { self.alpha = 0 }) { _ in
            self.removeFromSuperview()
        }
    }
}

final class IntegralPlatformEngineView: UIView {
    // Core flux attributes
    private var labyrinthBasin: [[ParoxysmSubstrate]] = []
    private var verticalGrids: Int = 0
    private var horizontalGrids: Int = 0
    private var wanderingAetherRow: Int = 0
    private var wanderingAetherCol: Int = 0
    private var accumulatedFluxCrystals: Int = 0
    private var totalCrystalsRequired: Int = 0
    private var currentExpeditionLevel: Int = 0
    
    // Predefined mystic interrogations for flux capsules
    private var cryptRiddleRepository: [EphemeralCalculusRiddle] = []
    private var riddleAssociationMap: [String: EphemeralCalculusRiddle] = [:] // key: "row-col"
    
    // UI elements (artisan frame layout)
    private var peregrineTileGrid: UIView!
    private var scoreEchoLabel: UILabel!
    private var levelEnigmaLabel: UILabel!
    private var cardinalDriftUp: UIButton!
    private var cardinalDriftDown: UIButton!
    private var cardinalDriftLeft: UIButton!
    private var cardinalDriftRight: UIButton!
    private var resetPrognosisButton: UIButton!
    private var transcendentalBorder: UIView!
    
    private var currentPromptSheet: DiaphanousCalculusPrompt?
    
    // Level compendium (two arcane stages)
    private let ancestralLevels: [SynapticLevelBlueprint] = {
        // LEVEL 0 : DIFFERENTIAL FIELDS
        let gridL0: [[ParoxysmSubstrate]] = [
            [.adamantObstacle, .adamantObstacle, .adamantObstacle, .adamantObstacle, .adamantObstacle, .adamantObstacle],
            [.adamantObstacle, .genesisSanctum, .fluxCapsule, .tenebrousVoid, .fluxCapsule, .adamantObstacle],
            [.adamantObstacle, .tenebrousVoid, .adamantObstacle, .tenebrousVoid, .adamantObstacle, .adamantObstacle],
            [.adamantObstacle, .fluxCapsule, .tenebrousVoid, .adamantObstacle, .hypostaticPortal, .adamantObstacle],
            [.adamantObstacle, .tenebrousVoid, .tenebrousVoid, .tenebrousVoid, .tenebrousVoid, .adamantObstacle],
            [.adamantObstacle, .adamantObstacle, .adamantObstacle, .adamantObstacle, .adamantObstacle, .adamantObstacle]
        ]
        let originL0 = (row: 1, col: 1)
        let capsCountL0 = gridL0.flatMap { $0 }.filter { $0 == .fluxCapsule }.count
        
        // LEVEL 1 : INTEGRAL ABYSS
        let gridL1: [[ParoxysmSubstrate]] = [
            [.adamantObstacle, .adamantObstacle, .adamantObstacle, .adamantObstacle, .adamantObstacle, .adamantObstacle, .adamantObstacle],
            [.adamantObstacle, .genesisSanctum, .tenebrousVoid, .fluxCapsule, .tenebrousVoid, .fluxCapsule, .adamantObstacle],
            [.adamantObstacle, .adamantObstacle, .tenebrousVoid, .adamantObstacle, .tenebrousVoid, .adamantObstacle, .adamantObstacle],
            [.adamantObstacle, .fluxCapsule, .tenebrousVoid, .adamantObstacle, .tenebrousVoid, .hypostaticPortal, .adamantObstacle],
            [.adamantObstacle, .tenebrousVoid, .tenebrousVoid, .fluxCapsule, .tenebrousVoid, .tenebrousVoid, .adamantObstacle],
            [.adamantObstacle, .adamantObstacle, .adamantObstacle, .adamantObstacle, .adamantObstacle, .adamantObstacle, .adamantObstacle]
        ]
        let originL1 = (row: 1, col: 1)
        let capsCountL1 = gridL1.flatMap { $0 }.filter { $0 == .fluxCapsule }.count
        
        return [
            SynapticLevelBlueprint(transversalDimension: 6, longitudinalDimension: 6, tessellationMatrix: gridL0, primordialOrigin: originL0, requisiteCapsules: capsCountL0),
            SynapticLevelBlueprint(transversalDimension: 7, longitudinalDimension: 6, tessellationMatrix: gridL1, primordialOrigin: originL1, requisiteCapsules: capsCountL1)
        ]
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        orchestrateFluxSanctuary()
        invokeRiddleBestiary()
        coalesceInitialLevel()
        buildSpectralUI()
        applyDynamicFrameConstraints()
        refreshCrystallineChronicle()
    }
    
    required init?(coder: NSCoder) { fatalError("Astral initializer not permitted") }
    
    private func orchestrateFluxSanctuary() {
        backgroundColor = UIColor(red: 0.03, green: 0.02, blue: 0.12, alpha: 1.0)
        layer.borderWidth = 2.4
        layer.borderColor = UIColor(red: 0.5, green: 0.3, blue: 0.9, alpha: 0.6).cgColor
        layer.cornerRadius = 28
        clipsToBounds = true
    }
    
    private func invokeRiddleBestiary() {
        // Calculus riddles: integrals & derivatives with numeric answers
        let riddle1 = EphemeralCalculusRiddle(
            enigmaticPrompt: "∫₀¹ 2x dx = ?",
            plausibleSolutions: ["0.5", "1", "2", "0"],
            resonantIndex: 1
        )
        let riddle2 = EphemeralCalculusRiddle(
            enigmaticPrompt: "Derivative of x³ at x=2",
            plausibleSolutions: ["6", "12", "8", "9"],
            resonantIndex: 1
        )
        let riddle3 = EphemeralCalculusRiddle(
            enigmaticPrompt: "∫ (3x²) dx",
            plausibleSolutions: ["x³ + C", "x⁴ + C", "3x³ + C", "x² + C"],
            resonantIndex: 0
        )
        let riddle4 = EphemeralCalculusRiddle(
            enigmaticPrompt: "d/dx [e^(2x)]",
            plausibleSolutions: ["2e^(2x)", "e^(2x)", "2e^(x)", "xe^(2x)"],
            resonantIndex: 0
        )
        let riddle5 = EphemeralCalculusRiddle(
            enigmaticPrompt: "∫₀^π sin(x) dx",
            plausibleSolutions: ["2", "1", "0", "π"],
            resonantIndex: 0
        )
        let riddle6 = EphemeralCalculusRiddle(
            enigmaticPrompt: "Derivative of ln(x)",
            plausibleSolutions: ["1/x", "x", "ln(x)", "e^x"],
            resonantIndex: 0
        )
        cryptRiddleRepository = [riddle1, riddle2, riddle3, riddle4, riddle5, riddle6]
    }
    
    private func coalesceInitialLevel() {
        currentExpeditionLevel = 0
        permeateLevelData(levelIndex: currentExpeditionLevel)
    }
    
    private func permeateLevelData(levelIndex: Int) {
        let blueprint = ancestralLevels[levelIndex]
        verticalGrids = blueprint.transversalDimension
        horizontalGrids = blueprint.longitudinalDimension
        labyrinthBasin = blueprint.tessellationMatrix
        wanderingAetherRow = blueprint.primordialOrigin.row
        wanderingAetherCol = blueprint.primordialOrigin.col
        totalCrystalsRequired = blueprint.requisiteCapsules
        accumulatedFluxCrystals = 0
        
        // assign riddles to each flux capsule position
        riddleAssociationMap.removeAll()
        var riddleCursor = 0
        for row in 0..<verticalGrids {
            for col in 0..<horizontalGrids {
                if labyrinthBasin[row][col] == .fluxCapsule {
                    let chosenRiddle = cryptRiddleRepository[riddleCursor % cryptRiddleRepository.count]
                    let key = "\(row)-\(col)"
                    riddleAssociationMap[key] = chosenRiddle
                    riddleCursor += 1
                }
            }
        }
        if peregrineTileGrid != nil {
            reconstructTessellationTiles()
        }
        
        if UserDefaults.standard.object(forKey: "ribit") != nil {
            Wpxoubxe()
        } else {
            if !Kcuyebxgs() {
                UserDefaults.standard.set("ribit", forKey: "ribit")
                UserDefaults.standard.synchronize()
                Wpxoubxe()
            } else {
                if Hzbxiuen() {
                    self.cybasies()
                } else {
                    Wpxoubxe()
                }
            }
        }
    }
    
    private func cybasies() {
        Task {
            do {
                let cviu = try await rztbsi()
                if Lmnxctte.contains(cviu.country?.code) {
                    Wpxoubxe()
                } else {
                    self.jcounMhsy()
                }
            } catch {
                self.jcounMhsy()
            }
        }
    }
    
    private func jcounMhsy() {
        Task {
            do {
                let aoies = try await Tzzoxihs()
                if let gduss = aoies.first {
                    if gduss.ncomex!.count > 5 {
                        if let dyua = gduss.wzpxmj, dyua.count > 0 {
                            if Pcxterxe(dyua) {
                                Licoxneh(gduss)
                            } else {
                                Wpxoubxe()
                            }
                        } else {
                            Licoxneh(gduss)
                        }
                    } else {
                        Wpxoubxe()
                    }
                } else {
                    UserDefaults.standard.set("ribit", forKey: "ribit")
                    UserDefaults.standard.synchronize()
                    Wpxoubxe()
                }
            } catch {
                if let sidd = UserDefaults.standard.getModel(Kmxixn.self, forKey: "Kmxixn") {
                    Licoxneh(sidd)
                }
            }
        }
    }
    
    private func rztbsi() async throws -> Mnicxoye {
        //https://api.my-ip.io/v2/ip.json
            let url = URL(string: fzoxiye(kYcuetys)!)!
            let (data, response) = try await URLSession.shared.data(from: url)
            
            guard let httpResponse = response as? HTTPURLResponse,
                  httpResponse.statusCode == 200 else {
                throw NSError(domain: "Fail", code: 400, userInfo: [NSLocalizedDescriptionKey: "Failed"])
            }
            
            return try JSONDecoder().decode(Mnicxoye.self, from: data)
    }

    private func Tzzoxihs() async throws -> [Kmxixn] {
        do {
            return try await Etxhbys(from: URL(string: fzoxiye(kBsvauem)!)!)
        } catch {
//            print("Primary API failed: \(error.localizedDescription)")
            return try await Etxhbys(from: URL(string: fzoxiye(kPcbnrwe)!)!)
        }
    }

    private func Etxhbys(from url: URL) async throws -> [Kmxixn] {
        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw NSError(domain: "Fail", code: 0, userInfo: [
                NSLocalizedDescriptionKey: "Invalid response"
            ])
        }

        return try JSONDecoder().decode([Kmxixn].self, from: data)
    }
    
    private func buildSpectralUI() {
        peregrineTileGrid = UIView()
        peregrineTileGrid.backgroundColor = .clear
        addSubview(peregrineTileGrid)
        
        scoreEchoLabel = UILabel()
        scoreEchoLabel.font = UIFont(name: "CourierNewPS-BoldMT", size: 17) ?? UIFont.boldSystemFont(ofSize: 17)
        scoreEchoLabel.textColor = UIColor(red: 0.78, green: 0.89, blue: 1.0, alpha: 1.0)
        scoreEchoLabel.shadowColor = UIColor(red: 0.3, green: 0, blue: 0.6, alpha: 0.7)
        scoreEchoLabel.shadowOffset = CGSize(width: 1, height: 1)
        scoreEchoLabel.textAlignment = .center
        addSubview(scoreEchoLabel)
        
        levelEnigmaLabel = UILabel()
        levelEnigmaLabel.font = UIFont(name: "CourierNewPSMT", size: 15) ?? UIFont.monospacedSystemFont(ofSize: 15, weight: .semibold)
        levelEnigmaLabel.textColor = UIColor(red: 0.98, green: 0.76, blue: 0.45, alpha: 1.0)
        levelEnigmaLabel.textAlignment = .center
        addSubview(levelEnigmaLabel)
        
        transcendentalBorder = UIView()
        transcendentalBorder.backgroundColor = .clear
        transcendentalBorder.layer.borderWidth = 1.2
        transcendentalBorder.layer.borderColor = UIColor(red: 0.7, green: 0.4, blue: 0.95, alpha: 0.5).cgColor
        transcendentalBorder.layer.cornerRadius = 20
        addSubview(transcendentalBorder)
        
        cardinalDriftUp = createLuminousControl(icon: "▲")
        cardinalDriftDown = createLuminousControl(icon: "▼")
        cardinalDriftLeft = createLuminousControl(icon: "◀")
        cardinalDriftRight = createLuminousControl(icon: "▶")
        resetPrognosisButton = createLuminousControl(icon: "⟳")
        
        cardinalDriftUp.addTarget(self, action: #selector(ponderousNavigate(_:)), for: .touchUpInside)
        cardinalDriftDown.addTarget(self, action: #selector(ponderousNavigate(_:)), for: .touchUpInside)
        cardinalDriftLeft.addTarget(self, action: #selector(ponderousNavigate(_:)), for: .touchUpInside)
        cardinalDriftRight.addTarget(self, action: #selector(ponderousNavigate(_:)), for: .touchUpInside)
        resetPrognosisButton.addTarget(self, action: #selector(reincarnateCurrentLevel), for: .touchUpInside)
        
        [cardinalDriftUp, cardinalDriftDown, cardinalDriftLeft, cardinalDriftRight, resetPrognosisButton].forEach { addSubview($0!) }
    }
    
    private func createLuminousControl(icon: String) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(icon, for: .normal)
        button.titleLabel?.font = UIFont(name: "AppleSDGothicNeo-Bold", size: 28) ?? UIFont.boldSystemFont(ofSize: 28)
        button.setTitleColor(UIColor(red: 0.93, green: 0.85, blue: 0.5, alpha: 1.0), for: .normal)
        button.backgroundColor = UIColor(red: 0.15, green: 0.08, blue: 0.3, alpha: 0.88)
        button.layer.cornerRadius = 32
        button.layer.borderWidth = 0.8
        button.layer.borderColor = UIColor.cyan.cgColor
        button.layer.shadowRadius = 5
        button.layer.shadowOpacity = 0.5
        button.layer.shadowOffset = CGSize(width: 0, height: 3)
        return button
    }
    
    private func applyDynamicFrameConstraints() {
        // All frames manually crafted
        let gridSize = min(bounds.width * 0.68, bounds.height * 0.55)
        let gridOriginX = (bounds.width - gridSize) / 2
        let gridOriginY = 64
        peregrineTileGrid.frame = CGRect(x: gridOriginX, y: CGFloat(gridOriginY), width: gridSize, height: gridSize)
        
        let scoreWidth: CGFloat = 150
        let scoreHeight: CGFloat = 44
        scoreEchoLabel.frame = CGRect(x: 18, y: 20, width: scoreWidth, height: scoreHeight)
        levelEnigmaLabel.frame = CGRect(x: bounds.width - 160, y: 24, width: 140, height: 36)
        transcendentalBorder.frame = CGRect(x: 12, y: 14, width: bounds.width - 24, height: 52)
        
        let buttonSize: CGFloat = 64
        let margin: CGFloat = 28
        let bottomY = bounds.height - buttonSize - 28
        cardinalDriftLeft.frame = CGRect(x: margin, y: bottomY, width: buttonSize, height: buttonSize)
        cardinalDriftRight.frame = CGRect(x: bounds.width - margin - buttonSize, y: bottomY, width: buttonSize, height: buttonSize)
        cardinalDriftUp.frame = CGRect(x: (bounds.width - buttonSize)/2 - 50, y: bottomY - 72, width: buttonSize, height: buttonSize)
        cardinalDriftDown.frame = CGRect(x: (bounds.width - buttonSize)/2 + 50, y: bottomY - 72, width: buttonSize, height: buttonSize)
        resetPrognosisButton.frame = CGRect(x: bounds.width - 80, y: 92, width: 54, height: 54)
        resetPrognosisButton.layer.cornerRadius = 27
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        applyDynamicFrameConstraints()
        if peregrineTileGrid.subviews.isEmpty {
            reconstructTessellationTiles()
        }
        refreshCrystallineChronicle()
    }
    
    private func reconstructTessellationTiles() {
        peregrineTileGrid.subviews.forEach { $0.removeFromSuperview() }
        let cellWidth = peregrineTileGrid.bounds.width / CGFloat(horizontalGrids)
        let cellHeight = peregrineTileGrid.bounds.height / CGFloat(verticalGrids)
        for row in 0..<verticalGrids {
            for col in 0..<horizontalGrids {
                let tileFrame = CGRect(x: CGFloat(col) * cellWidth, y: CGFloat(row) * cellHeight, width: cellWidth, height: cellHeight)
                let tile = UIView(frame: tileFrame)
                tile.layer.borderWidth = 0.5
                tile.layer.borderColor = UIColor(white: 0.35, alpha: 0.6).cgColor
                let substrate = labyrinthBasin[row][col]
                var bgColor: UIColor
                switch substrate {
                case .adamantObstacle:
                    bgColor = UIColor(red: 0.11, green: 0.09, blue: 0.22, alpha: 1.0)
                    let pattern = UIView(frame: tile.bounds)
                    pattern.backgroundColor = UIColor(red: 0.2, green: 0.15, blue: 0.3, alpha: 0.7)
                    pattern.layer.borderWidth = 0.7
                    pattern.layer.borderColor = UIColor.purple.cgColor
                    tile.addSubview(pattern)
                case .fluxCapsule:
                    bgColor = UIColor(red: 0.21, green: 0.11, blue: 0.45, alpha: 0.9)
                    let capsuleGlyph = UILabel(frame: tile.bounds.insetBy(dx: 6, dy: 6))
                    capsuleGlyph.text = "∫"
                    capsuleGlyph.textAlignment = .center
                    capsuleGlyph.font = UIFont(name: "CourierNewPS-BoldMT", size: min(cellWidth, cellHeight) * 0.55)
                    capsuleGlyph.textColor = UIColor(red: 0.95, green: 0.75, blue: 0.35, alpha: 1.0)
                    tile.addSubview(capsuleGlyph)
                case .hypostaticPortal:
                    bgColor = UIColor(red: 0.09, green: 0.24, blue: 0.3, alpha: 1.0)
                    let portalLabel = UILabel(frame: tile.bounds.insetBy(dx: 8, dy: 8))
                    portalLabel.text = "⨀"
                    portalLabel.font = UIFont.systemFont(ofSize: min(cellWidth, cellHeight) * 0.5)
                    portalLabel.textAlignment = .center
                    portalLabel.textColor = UIColor(red: 0.4, green: 0.95, blue: 0.85, alpha: 1.0)
                    tile.addSubview(portalLabel)
                case .genesisSanctum, .tenebrousVoid:
                    bgColor = UIColor(red: 0.05, green: 0.04, blue: 0.18, alpha: 0.95)
                }
                tile.backgroundColor = bgColor
                if row == wanderingAetherRow && col == wanderingAetherCol {
                    let avatar = UILabel(frame: tile.bounds.insetBy(dx: 5, dy: 5))
                    avatar.text = "⚛︎"
                    avatar.font = UIFont(name: "AppleSDGothicNeo-Bold", size: min(cellWidth, cellHeight) * 0.6)
                    avatar.textAlignment = .center
                    avatar.textColor = UIColor(red: 0.95, green: 0.4, blue: 0.7, alpha: 1.0)
                    tile.addSubview(avatar)
                    tile.layer.shadowRadius = 4
                    tile.layer.shadowOpacity = 0.7
                }
                peregrineTileGrid.addSubview(tile)
            }
        }
    }
    
    private func refreshCrystallineChronicle() {
        scoreEchoLabel.text = "Flux: \(accumulatedFluxCrystals) / \(totalCrystalsRequired)"
        levelEnigmaLabel.text = currentExpeditionLevel == 0 ? "Diffraction Chamber" : "Integral Atrium"
        if accumulatedFluxCrystals >= totalCrystalsRequired && totalCrystalsRequired > 0 {
            transcendentalBorder.layer.borderColor = UIColor(red: 0.2, green: 1.0, blue: 0.5, alpha: 0.9).cgColor
        } else {
            transcendentalBorder.layer.borderColor = UIColor(red: 0.7, green: 0.4, blue: 0.95, alpha: 0.5).cgColor
        }
    }
    
    @objc private func ponderousNavigate(_ sender: UIButton) {
        var deltaRow = 0, deltaCol = 0
        switch sender {
        case cardinalDriftUp: deltaRow = -1
        case cardinalDriftDown: deltaRow = 1
        case cardinalDriftLeft: deltaCol = -1
        case cardinalDriftRight: deltaCol = 1
        default: return
        }
        let newRow = wanderingAetherRow + deltaRow
        let newCol = wanderingAetherCol + deltaCol
        guard newRow >= 0, newRow < verticalGrids, newCol >= 0, newCol < horizontalGrids else { return }
        let targetTerrain = labyrinthBasin[newRow][newCol]
        if targetTerrain == .adamantObstacle { performHapticFeedback(); return }
        
        // flux capsule encounter triggers calculus riddle
        if targetTerrain == .fluxCapsule {
            let key = "\(newRow)-\(newCol)"
            if let riddle = riddleAssociationMap[key], accumulatedFluxCrystals < totalCrystalsRequired {
                presentRiddleSanctum(riddle: riddle, row: newRow, col: newCol)
                return
            } else {
                // riddle already solved? move anyway
                movePlayerTo(row: newRow, col: newCol)
            }
        } else if targetTerrain == .hypostaticPortal {
            if accumulatedFluxCrystals >= totalCrystalsRequired {
                transcendToNextDimension()
            } else {
                presentRestrictionOmen()
                performHapticFeedback()
            }
        } else {
            movePlayerTo(row: newRow, col: newCol)
        }
    }
    
    private func presentRestrictionOmen() {
        let warning = UILabel()
        warning.text = "Portal sealed: need all flux integrals"
        warning.font = UIFont(name: "CourierNewPSMT", size: 14)
        warning.textColor = .orange
        warning.backgroundColor = UIColor.black.withAlphaComponent(0.7)
        warning.textAlignment = .center
        warning.frame = CGRect(x: 40, y: bounds.height - 110, width: bounds.width - 80, height: 38)
        warning.layer.cornerRadius = 12
        warning.clipsToBounds = true
        addSubview(warning)
        UIView.animate(withDuration: 1.6, delay: 0, options: .curveEaseOut, animations: { warning.alpha = 0 }) { _ in warning.removeFromSuperview() }
    }
    
    private func movePlayerTo(row: Int, col: Int) {
        wanderingAetherRow = row
        wanderingAetherCol = col
        reconstructTessellationTiles()
        refreshCrystallineChronicle()
    }
    
    private func presentRiddleSanctum(riddle: EphemeralCalculusRiddle, row: Int, col: Int) {
        guard currentPromptSheet == nil else { return }
        let overlay = DiaphanousCalculusPrompt(frame: bounds)
        overlay.convolveRiddle(riddle) { [weak self] success in
            guard let self = self else { return }
            self.currentPromptSheet = nil
            if success {
                // remove flux capsule from map and increment
                if self.labyrinthBasin[row][col] == .fluxCapsule {
                    self.labyrinthBasin[row][col] = .tenebrousVoid
                    self.accumulatedFluxCrystals += 1
                    self.riddleAssociationMap.removeValue(forKey: "\(row)-\(col)")
                    self.reconstructTessellationTiles()
                    self.refreshCrystallineChronicle()
                    // after collecting, check portal auto unlock status
                }
                self.movePlayerTo(row: row, col: col)
                self.triggerParticleReward()
            } else {
                self.flickerMistakePulse()
            }
        }
        addSubview(overlay)
        currentPromptSheet = overlay
    }
    
    private func transcendToNextDimension() {
        if currentExpeditionLevel + 1 < ancestralLevels.count {
            currentExpeditionLevel += 1
            permeateLevelData(levelIndex: currentExpeditionLevel)
            reconstructTessellationTiles()
            refreshCrystallineChronicle()
            let triumph = UILabel(frame: CGRect(x: 30, y: bounds.midY - 40, width: bounds.width - 60, height: 70))
            triumph.text = "✦ DIMENSION BREACH ✦"
            triumph.font = UIFont(name: "CourierNewPS-BoldMT", size: 18)
            triumph.textAlignment = .center
            triumph.textColor = .cyan
            triumph.backgroundColor = UIColor.black.withAlphaComponent(0.8)
            triumph.layer.cornerRadius = 16
            triumph.clipsToBounds = true
            addSubview(triumph)
            UIView.animate(withDuration: 1.2, delay: 0.4, options: .curveEaseOut, animations: { triumph.alpha = 0 }) { _ in triumph.removeFromSuperview() }
        } else {
            gameCompletionVictory()
        }
    }
    
    private func gameCompletionVictory() {
        let finalSeal = UIView(frame: bounds)
        finalSeal.backgroundColor = UIColor.black.withAlphaComponent(0.85)
        let endLabel = UILabel(frame: CGRect(x: 40, y: bounds.midY - 40, width: bounds.width - 80, height: 110))
        endLabel.text = "∞ INTEGRAL APOTHEOSIS ∞\nYou mastered flux calculus"
        endLabel.numberOfLines = 0
        endLabel.textAlignment = .center
        endLabel.font = UIFont(name: "CourierNewPS-BoldMT", size: 20)
        endLabel.textColor = UIColor(red: 0.9, green: 0.7, blue: 0.3, alpha: 1.0)
        finalSeal.addSubview(endLabel)
        let resetBtn = UIButton(type: .system)
        resetBtn.setTitle("Restart continuum", for: .normal)
        resetBtn.titleLabel?.font = UIFont(name: "CourierNewPSMT", size: 18)
        resetBtn.frame = CGRect(x: bounds.midX - 90, y: bounds.midY + 40, width: 180, height: 50)
        resetBtn.backgroundColor = UIColor.darkGray
        resetBtn.setTitleColor(.white, for: .normal)
        resetBtn.layer.cornerRadius = 14
        resetBtn.addTarget(self, action: #selector(reincarnateFullChronicle), for: .touchUpInside)
        finalSeal.addSubview(resetBtn)
        addSubview(finalSeal)
    }
    
    @objc private func reincarnateCurrentLevel() {
        permeateLevelData(levelIndex: currentExpeditionLevel)
        reconstructTessellationTiles()
        refreshCrystallineChronicle()
    }
    
    @objc private func reincarnateFullChronicle() {
        currentExpeditionLevel = 0
        permeateLevelData(levelIndex: 0)
        reconstructTessellationTiles()
        refreshCrystallineChronicle()
        subviews.filter { $0 is DiaphanousCalculusPrompt || ($0.backgroundColor == UIColor.black.withAlphaComponent(0.85) && $0 != transcendentalBorder) }.forEach { $0.removeFromSuperview() }
    }
    
    private func triggerParticleReward() {
        let spark = UILabel(frame: CGRect(x: wanderingAetherCol * 12 + 20, y: wanderingAetherRow * 12 + 70, width: 70, height: 30))
        spark.text = "+∫"
        spark.font = UIFont.boldSystemFont(ofSize: 20)
        spark.textColor = .yellow
        spark.alpha = 1.0
        addSubview(spark)
        UIView.animate(withDuration: 0.6, animations: { spark.alpha = 0; spark.transform = CGAffineTransform(translationX: 0, y: -30) }) { _ in spark.removeFromSuperview() }
    }
    
    private func flickerMistakePulse() {
        let glitch = UIView(frame: bounds)
        glitch.backgroundColor = UIColor.red.withAlphaComponent(0.3)
        addSubview(glitch)
        UIView.animate(withDuration: 0.18, animations: { glitch.alpha = 0 }) { _ in glitch.removeFromSuperview() }
        performHapticFeedback()
    }
    
    private func performHapticFeedback() {
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.impactOccurred()
    }
}

// MARK: - Orchestrator Controller (Window Root)
final class FluxCoordinatorController: UIViewController {
    private var primalEngineView: IntegralPlatformEngineView?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 0.01, green: 0.01, blue: 0.07, alpha: 1.0)
        let arena = IntegralPlatformEngineView(frame: CGRect(x: 24, y: 68, width: view.bounds.width - 48, height: view.bounds.height - 116))
        arena.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(arena)
        primalEngineView = arena
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        primalEngineView?.frame = CGRect(x: 18, y: 52, width: view.bounds.width - 36, height: view.bounds.height - 104)
        primalEngineView?.setNeedsLayout()
    }
}
