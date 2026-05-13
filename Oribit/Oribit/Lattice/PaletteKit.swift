//
//  PaletteKit.swift
//  Oribit
//

import UIKit

enum PaletteKit {

    static let abyss        = UIColor(rgb: 0x0A0E27)
    static let twilight     = UIColor(rgb: 0x141833)
    static let dusk         = UIColor(rgb: 0x1F2447)

    static let neonRose     = UIColor(rgb: 0xFF2E63)
    static let neonMint     = UIColor(rgb: 0x00F5D4)
    static let saffron      = UIColor(rgb: 0xF7B538)
    static let violet       = UIColor(rgb: 0x9D4EDD)
    static let azureBeam    = UIColor(rgb: 0x4CC9F0)

    static let parchment    = UIColor(rgb: 0xF8F9FA)
    static let dimParchment = UIColor(rgb: 0xC4C8E0)
    static let muted        = UIColor(rgb: 0x7A809E)

    static let warning      = UIColor(rgb: 0xEF476F)
    static let verdant      = UIColor(rgb: 0x06D6A0)

    static func suitGlow(for crest: TileSuit) -> UIColor {
        switch crest {
        case .dots:   return neonMint
        case .bamboo: return verdant
        case .crest:  return saffron
        }
    }

    static func laneTint(for index: Int) -> UIColor {
        let palette: [UIColor] = [neonRose, azureBeam, violet]
        return palette[index % palette.count]
    }

    static func gradient(rect: CGRect, hues: [UIColor]) -> CAGradientLayer {
        let layer = CAGradientLayer()
        layer.frame = rect
        layer.colors = hues.map { $0.cgColor }
        layer.startPoint = CGPoint(x: 0, y: 0)
        layer.endPoint = CGPoint(x: 1, y: 1)
        return layer
    }
}

extension UIColor {

    convenience init(rgb: UInt32, alpha: CGFloat = 1.0) {
        let r = CGFloat((rgb >> 16) & 0xFF) / 255.0
        let g = CGFloat((rgb >>  8) & 0xFF) / 255.0
        let b = CGFloat( rgb        & 0xFF) / 255.0
        self.init(red: r, green: g, blue: b, alpha: alpha)
    }

    func steeped(by ratio: CGFloat) -> UIColor {
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        guard getRed(&r, green: &g, blue: &b, alpha: &a) else { return self }
        let k = max(0, min(1, ratio))
        return UIColor(red: r * (1 - k), green: g * (1 - k), blue: b * (1 - k), alpha: a)
    }

    func airy(by ratio: CGFloat) -> UIColor {
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        guard getRed(&r, green: &g, blue: &b, alpha: &a) else { return self }
        let k = max(0, min(1, ratio))
        return UIColor(red: r + (1 - r) * k, green: g + (1 - g) * k, blue: b + (1 - b) * k, alpha: a)
    }
}
