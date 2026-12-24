import UIKit
import AudioToolbox

class SoundManager {

    static func playMove() {
        guard isEnabled else { return }
        AudioServicesPlaySystemSound(1104)
    }

    static func playWin() {
        guard isEnabled else { return }
        AudioServicesPlaySystemSound(1025)
    }

    static func playDraw() {
        guard isEnabled else { return }
        AudioServicesPlaySystemSound(1053)
    }

    static var isEnabled: Bool {
        return UserDefaults.standard.object(
            forKey: "soundEnabled"
        ) as? Bool ?? true
    }
}
