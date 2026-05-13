// InputHandler.swift
// Oribit
//
// Translates a screen-space tap into a tile promotion action.
// Nearest-tile hit-testing uses arc-gap collision to prevent overlap.

import UIKit

enum InputResult {
    case ignored
    case rejected(chip: TileNode)
    case promoted
}

final class InputHandler {

    private let board: GameBoard

    init(board: GameBoard) {
        self.board = board
    }

    func pickChip(at point: CGPoint) -> TileNode? {
        board.pickChip(at: point)
    }

    func promote(_ chip: TileNode, completion: @escaping () -> Void) -> InputResult {
        guard board.canPromote(chip) else {
            return .rejected(chip: chip)
        }

        board.promote(chip, completion: completion)
        return .promoted
    }
}
