import UIKit

class SettingsViewController: UIViewController {

    let soundSwitch = UISwitch()
    let musicSwitch = UISwitch()

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = UIColor(
            red: 0.04, green: 0.07, blue: 0.15, alpha: 1
        )

        title = "SETTINGS"

        setupSettings()
    }

    func setupSettings() {
        let soundLabel = UILabel()
        soundLabel.text = "Sound Effects"
        soundLabel.textColor = .white
        soundLabel.font = UIFont.systemFont(ofSize: 18)

        let musicLabel = UILabel()
        musicLabel.text = "Background Music"
        musicLabel.textColor = .white
        musicLabel.font = UIFont.systemFont(ofSize: 18)

        soundSwitch.isOn = UserDefaults.standard.object(
            forKey: "soundEnabled"
        ) as? Bool ?? true

        musicSwitch.isOn = UserDefaults.standard.object(
            forKey: "musicEnabled"
        ) as? Bool ?? false

        soundSwitch.addTarget(
            self,
            action: #selector(soundChanged),
            for: .valueChanged
        )

        musicSwitch.addTarget(
            self,
            action: #selector(musicChanged),
            for: .valueChanged
        )

        let soundRow = UIStackView(
            arrangedSubviews: [soundLabel, soundSwitch]
        )

        let musicRow = UIStackView(
            arrangedSubviews: [musicLabel, musicSwitch]
        )

        soundRow.frame = CGRect(x: 25, y: 150, width: view.bounds.width - 50, height: 50)
        musicRow.frame = CGRect(x: 25, y: 220, width: view.bounds.width - 50, height: 50)

        soundRow.axis = .horizontal
        musicRow.axis = .horizontal

        soundRow.distribution = .equalSpacing
        musicRow.distribution = .equalSpacing

        view.addSubview(soundRow)
        view.addSubview(musicRow)
    }

    @objc func soundChanged() {
        UserDefaults.standard.set(
            soundSwitch.isOn,
            forKey: "soundEnabled"
        )
    }

    @objc func musicChanged() {
        UserDefaults.standard.set(
            musicSwitch.isOn,
            forKey: "musicEnabled"
        )
    }
}
