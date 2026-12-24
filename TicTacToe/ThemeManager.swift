import UIKit

enum AppTheme {
    case dark
    case light
}

class ThemeManager {

    static let shared = ThemeManager()

    private let themeKey = "appTheme"

    var currentTheme: AppTheme {
        get {
            let saved = UserDefaults.standard.string(forKey: themeKey)
            return saved == "light" ? .light : .dark
        }
        set {
            UserDefaults.standard.set(
                newValue == .light ? "light" : "dark",
                forKey: themeKey
            )
        }
    }

    var backgroundColor: UIColor {
        currentTheme == .dark
        ? UIColor(red: 0.04, green: 0.07, blue: 0.15, alpha: 1)
        : UIColor(red: 0.92, green: 0.95, blue: 1, alpha: 1)
    }

    var textColor: UIColor {
        currentTheme == .dark ? .white : .black
    }

    var accentColor: UIColor {
        currentTheme == .dark ? .cyan : .blue
    }

    func apply(to viewController: UIViewController) {
        viewController.view.backgroundColor = backgroundColor
    }
}
