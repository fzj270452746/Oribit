//
//  LayoutMetrics.swift
//  Oribit
//

import UIKit

enum ScreenSize {
    case compact, regular, spacious
}

enum LayoutMetrics {

    static var screenSize: CGSize {
        UIScreen.main.bounds.size
    }

    static var idiom: ScreenSize {
        let w = screenSize.width
        if w >= 700 { return .spacious }
        if w >= 414 { return .regular }
        return .compact
    }

    static var isPad: Bool {
        UIDevice.current.userInterfaceIdiom == .pad
    }

    static var notchInset: CGFloat {
        let scenes = UIApplication.shared.connectedScenes
        let window = (scenes.first as? UIWindowScene)?.windows.first
        return window?.safeAreaInsets.top ?? 20
    }

    static var basinInset: CGFloat {
        let scenes = UIApplication.shared.connectedScenes
        let window = (scenes.first as? UIWindowScene)?.windows.first
        return window?.safeAreaInsets.bottom ?? 0
    }

    static func scaled(_ value: CGFloat) -> CGFloat {
        switch idiom {
        case .compact:  return value * 0.86
        case .regular:  return value
        case .spacious: return value * 1.04
        }
    }

    static func playRadius(maxBounds: CGRect) -> CGFloat {
        let inset: CGFloat = 12
        let limit = min(maxBounds.width, maxBounds.height) - inset * 2
        return limit / 2
    }

    static func tileDimension(for radius: CGFloat) -> CGFloat {
        max(34, min(56, radius * 0.18))
    }
}

extension UIView {

    func pinAround(in parent: UIView, padding: CGFloat = 0) {
        translatesAutoresizingMaskIntoConstraints = false
        parent.addSubview(self)
        NSLayoutConstraint.activate([
            topAnchor.constraint(equalTo: parent.topAnchor, constant: padding),
            leadingAnchor.constraint(equalTo: parent.leadingAnchor, constant: padding),
            trailingAnchor.constraint(equalTo: parent.trailingAnchor, constant: -padding),
            bottomAnchor.constraint(equalTo: parent.bottomAnchor, constant: -padding)
        ])
    }

    func centerWithin(_ parent: UIView, size: CGSize? = nil) {
        translatesAutoresizingMaskIntoConstraints = false
        parent.addSubview(self)
        NSLayoutConstraint.activate([
            centerXAnchor.constraint(equalTo: parent.centerXAnchor),
            centerYAnchor.constraint(equalTo: parent.centerYAnchor)
        ])
        if let s = size {
            NSLayoutConstraint.activate([
                widthAnchor.constraint(equalToConstant: s.width),
                heightAnchor.constraint(equalToConstant: s.height)
            ])
        }
    }
}
