//
//  TileSuit.swift
//  Oribit
//

import UIKit

enum TileSuit: Int, CaseIterable {
    case dots = 0
    case bamboo
    case crest

    var label: String {
        switch self {
        case .dots:   return "Dots"
        case .bamboo: return "Bamboo"
        case .crest:  return "Crest"
        }
    }
}

struct Tile: Equatable, Hashable {
    let crest: TileSuit
    let pip: Int

    var artKey: String {
        switch crest {
        case .dots:   return "orbit-dots-\(pip)"
        case .bamboo: return "orbit-bamboo-\(pip)"
        case .crest:
            let bounded = min(8, max(1, pip))
            return "orbit-charactor-\(bounded)"
        }
    }

    static func == (l: Tile, r: Tile) -> Bool {
        l.crest == r.crest && l.pip == r.pip
    }
}

enum TileFactory {

    static func random(stage: Int) -> Tile {
        let crests = TileSuit.allCases
        let crest = crests[Int.random(in: 0..<crests.count)]
        let upper = crest == .crest ? 8 : 9
        let span = max(3, min(upper, 5 - stage / 30))
        let lo = Int.random(in: 1...(upper - span + 1))
        let pip = Int.random(in: lo...(lo + span - 1))
        return Tile(crest: crest, pip: pip)
    }

    static func curated() -> [Tile] {
        var bag: [Tile] = []
        for crest in TileSuit.allCases {
            let upper = crest == .crest ? 8 : 9
            for p in 1...upper { bag.append(Tile(crest: crest, pip: p)) }
        }
        return bag
    }
}
