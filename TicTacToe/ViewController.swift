import UIKit

class ViewController: UIViewController {

    var currentPlayer = "X"
    var board = Array(repeating: "", count: 9)
    var buttons: [UIButton] = []
    var scoreX = UserDefaults.standard.integer(forKey: "scoreX")
    var scoreO = UserDefaults.standard.integer(forKey: "scoreO")
    var vsAI = true
    var humanPlayer = "X"

    var draws = UserDefaults.standard.integer(forKey: "draws")
    var winsX = UserDefaults.standard.integer(forKey: "winsX")
    var winsO = UserDefaults.standard.integer(forKey: "winsO")

    let statusLabel = UILabel()
    let scoreLabel = UILabel()
    let resetButton = UIButton(type: .system)
    let modeButton = UIButton(type: .system)
    let symbolButton = UIButton(type: .system)
    let resetScoreButton = UIButton(type: .system)
    let statisticsLabel = UILabel()
    let settingsButton = UIButton(type: .system)
    let aboutButton = UIButton(type: .system)
    let statisticsButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = UIColor(
            red: 0.04, green: 0.07, blue: 0.15, alpha: 1
        )

        setupInterface()
    }

    func setupInterface() {
        statusLabel.text = "TIC TAC TOE"
        statusLabel.textColor = .white
        statusLabel.font = UIFont.boldSystemFont(ofSize: 30)
        statusLabel.textAlignment = .center

        scoreLabel.text = "X: \\(scoreX)       O: \\(scoreO)"
        scoreLabel.textColor = .cyan
        scoreLabel.font = UIFont.systemFont(ofSize: 22)
        scoreLabel.textAlignment = .center

        resetButton.setTitle("NEW GAME", for: .normal)
        resetButton.setTitleColor(.black, for: .normal)
        resetButton.backgroundColor = .cyan
        resetButton.layer.cornerRadius = 14
        resetButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        resetButton.addTarget(
            self,
            action: #selector(resetGame),
            for: .touchUpInside
        )

        statisticsLabel.textColor = .white
        statisticsLabel.font = UIFont.systemFont(ofSize: 15)
        statisticsLabel.textAlignment = .center
        statisticsLabel.numberOfLines = 2
        updateStatistics()

        view.addSubview(statisticsLabel)

        statisticsButton.setTitle("STATISTICS", for: .normal)
        statisticsButton.setTitleColor(.white, for: .normal)
        statisticsButton.backgroundColor = UIColor(
            red: 0.20, green: 0.35, blue: 0.55, alpha: 1
        )
        statisticsButton.layer.cornerRadius = 12
        statisticsButton.addTarget(
            self,
            action: #selector(openStatistics),
            for: .touchUpInside
        )
        view.addSubview(statisticsButton)
        view.addSubview(statusLabel)
        view.addSubview(scoreLabel)
        view.addSubview(resetButton)

        settingsButton.setTitle("SETTINGS", for: .normal)
        settingsButton.setTitleColor(.white, for: .normal)
        settingsButton.backgroundColor = UIColor.darkGray
        settingsButton.layer.cornerRadius = 12
        settingsButton.addTarget(
            self,
            action: #selector(openSettings),
            for: .touchUpInside
        )
        view.addSubview(settingsButton)

        aboutButton.setTitle("ABOUT", for: .normal)
        aboutButton.setTitleColor(.white, for: .normal)
        aboutButton.backgroundColor = UIColor.darkGray
        aboutButton.layer.cornerRadius = 12
        aboutButton.addTarget(
            self,
            action: #selector(openAbout),
            for: .touchUpInside
        )
        view.addSubview(aboutButton)

        modeButton.setTitle("MODE: VS COMPUTER", for: .normal)
        modeButton.setTitleColor(.white, for: .normal)
        modeButton.backgroundColor = UIColor(
            red: 0.25, green: 0.35, blue: 0.55, alpha: 1
        )
        modeButton.layer.cornerRadius = 12
        modeButton.addTarget(
            self,
            action: #selector(changeMode),
            for: .touchUpInside
        )
        view.addSubview(modeButton)

        symbolButton.setTitle("PLAY AS: X", for: .normal)
        symbolButton.setTitleColor(.white, for: .normal)
        symbolButton.backgroundColor = UIColor.darkGray
        symbolButton.layer.cornerRadius = 12
        symbolButton.addTarget(
            self,
            action: #selector(changeSymbol),
            for: .touchUpInside
        )
        view.addSubview(symbolButton)

        resetScoreButton.setTitle("RESET SCORE", for: .normal)
        resetScoreButton.setTitleColor(.white, for: .normal)
        resetScoreButton.backgroundColor = UIColor(
            red: 0.65, green: 0.20, blue: 0.25, alpha: 1
        )
        resetScoreButton.layer.cornerRadius = 12
        resetScoreButton.addTarget(
            self,
            action: #selector(confirmResetScore),
            for: .touchUpInside
        )
        view.addSubview(resetScoreButton)

        for index in 0..<9 {
            let button = UIButton(type: .system)

            button.backgroundColor = UIColor(
                red: 0.13, green: 0.20, blue: 0.35, alpha: 1
            )

            button.layer.cornerRadius = 15
            button.setTitleColor(.white, for: .normal)
            button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 52)
            button.tag = index

            button.addTarget(
                self,
                action: #selector(playMove(_:)),
                for: .touchUpInside
            )

            view.addSubview(button)
            buttons.append(button)
        }
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()

        let width = view.bounds.width
        let height = view.bounds.height

        statusLabel.frame = CGRect(
            x: 20, y: height * 0.10,
            width: width - 40, height: 45
        )

        statisticsLabel.frame = CGRect(
            x: 15,
            y: height * 0.145,
            width: width - 30,
            height: 45
        )

        scoreLabel.frame = CGRect(
            x: 20, y: height * 0.20,
            width: width - 40, height: 35
        )

        let gap: CGFloat = 10
        let boardWidth = width - 50
        let cell = (boardWidth - gap * 2) / 3
        let startX = (width - boardWidth) / 2
        let startY = height * 0.31

        for index in 0..<9 {
            let row = index / 3
            let col = index % 3

            buttons[index].frame = CGRect(
                x: startX + CGFloat(col) * (cell + gap),
                y: startY + CGFloat(row) * (cell + gap),
                width: cell,
                height: cell
            )
        }

        symbolButton.frame = CGRect(
            x: 35,
            y: height * 0.285,
            width: width - 70,
            height: 42
        )

        modeButton.frame = CGRect(
            x: 35,
            y: height * 0.23,
            width: width - 70,
            height: 42
        )

        resetScoreButton.frame = CGRect(
            x: 35,
            y: height * 0.23 + 52,
            width: width - 70,
            height: 42
        )

        statisticsButton.frame = CGRect(
            x: 35,
            y: height - 175,
            width: width - 70,
            height: 45
        )

        aboutButton.frame = CGRect(
            x: 35,
            y: height - 120,
            width: width - 70,
            height: 45
        )

        settingsButton.frame = CGRect(
            x: 35,
            y: height - 65,
            width: width - 70,
            height: 45
        )

        resetButton.frame = CGRect(
            x: 35,
            y: startY + cell * 3 + gap * 3 + 25,
            width: width - 70,
            height: 55
        )
    }

    @objc func openStatistics() {
        let statistics = StatisticsViewController()

        statistics.winsX = UserDefaults.standard.integer(forKey: "winsX")
        statistics.winsO = UserDefaults.standard.integer(forKey: "winsO")
        statistics.draws = UserDefaults.standard.integer(forKey: "draws")

        statistics.modalPresentationStyle = .fullScreen
        present(statistics, animated: true)
    }

    @objc func openAbout() {
        let about = AboutViewController()
        about.modalPresentationStyle = .fullScreen
        present(about, animated: true)
    }

    @objc func openSettings() {
        let settings = SettingsViewController()
        settings.modalPresentationStyle = .fullScreen
        present(settings, animated: true)
    }

    @objc func changeSymbol() {
        humanPlayer = humanPlayer == "X" ? "O" : "X"

        symbolButton.setTitle(
            "PLAY AS: " + humanPlayer,
            for: .normal
        )

        resetGame()
    }

    @objc func changeMode() {
        vsAI.toggle()

        modeButton.setTitle(
            vsAI ? "MODE: VS COMPUTER" : "MODE: 2 PLAYERS",
            for: .normal
        )

        resetGame()
    }

    @objc func playMove(_ sender: UIButton) {
        let index = sender.tag

        if !board[index].isEmpty {
            return
        }

        board[index] = currentPlayer
        SoundManager.playMove()

        sender.setTitle(currentPlayer, for: .normal)

        sender.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
        UIView.animate(
            withDuration: 0.22,
            delay: 0,
            usingSpringWithDamping: 0.55,
            initialSpringVelocity: 0.7,
            options: [],
            animations: {
                sender.transform = .identity
            },
            completion: nil
        )

        let color = currentPlayer == "X" ? UIColor.cyan : UIColor.orange
        sender.setTitleColor(color, for: .normal)

        if checkWinner() {
            if currentPlayer == "X" {
                scoreX += 1
                winsX += 1
                UserDefaults.standard.set(winsX, forKey: "winsX")
                updateStatistics()
                UserDefaults.standard.set(scoreX, forKey: "scoreX")
            } else {
                scoreO += 1
                winsO += 1
                UserDefaults.standard.set(winsO, forKey: "winsO")
                updateStatistics()
                UserDefaults.standard.set(scoreO, forKey: "scoreO")
            }

            scoreLabel.text = "X: \(scoreX)       O: \(scoreO)"
            statusLabel.text = "\(currentPlayer) WINS!"
            SoundManager.playWin()

            let feedback = UINotificationFeedbackGenerator()
            feedback.notificationOccurred(.success)

            buttons.forEach { $0.isEnabled = false }

            for index in 0..<9 {
                UIView.animate(
                    withDuration: 0.25,
                    delay: Double(index) * 0.04,
                    options: [],
                    animations: {
                        self.buttons[index].alpha = 0.55
                    },
                    completion: nil
                )
            }
            return
        }

        if !board.contains("") {
            statusLabel.text = "DRAW!"
            SoundManager.playDraw()

            let feedback = UINotificationFeedbackGenerator()
            feedback.notificationOccurred(.warning)
            draws += 1
            UserDefaults.standard.set(draws, forKey: "draws")
            updateStatistics()
            return
        }

        currentPlayer = currentPlayer == "X" ? "O" : "X"
        statusLabel.text = "TURN: \(currentPlayer)"

        if vsAI && currentPlayer == "O" {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                self.makeAIMove()
            }
        }
    }


    func makeAIMove() {
        if !vsAI || currentPlayer != "O" {
            return
        }

        let move = findBestMove()

        guard let index = move else {
            return
        }

        let button = buttons[index]

        board[index] = "O"
        button.setTitle("O", for: .normal)
        button.setTitleColor(.orange, for: .normal)

        button.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)

        UIView.animate(
            withDuration: 0.22,
            delay: 0,
            usingSpringWithDamping: 0.55,
            initialSpringVelocity: 0.7,
            options: [],
            animations: {
                button.transform = .identity
            },
            completion: nil
        )

        if checkWinner() {
            scoreO += 1
                winsO += 1
                UserDefaults.standard.set(winsO, forKey: "winsO")
                updateStatistics()
                UserDefaults.standard.set(scoreO, forKey: "scoreO")
            scoreLabel.text = "X: \(scoreX)       O: \(scoreO)"
            statusLabel.text = "O WINS!"
            SoundManager.playWin()

            let feedback = UINotificationFeedbackGenerator()
            feedback.notificationOccurred(.success)

            buttons.forEach { $0.isEnabled = false }

            for index in 0..<9 {
                UIView.animate(
                    withDuration: 0.25,
                    delay: Double(index) * 0.04,
                    options: [],
                    animations: {
                        self.buttons[index].alpha = 0.55
                    },
                    completion: nil
                )
            }
            return
        }

        if !board.contains("") {
            statusLabel.text = "DRAW!"
            SoundManager.playDraw()

            let feedback = UINotificationFeedbackGenerator()
            feedback.notificationOccurred(.warning)
            draws += 1
            UserDefaults.standard.set(draws, forKey: "draws")
            updateStatistics()
            return
        }

        currentPlayer = "X"
        statusLabel.text = "TURN: X"
    }

    func findBestMove() -> Int? {
        for player in ["O", "X"] {
            for index in 0..<9 where board[index].isEmpty {
                board[index] = player
                let wins = checkWinner()
                board[index] = ""

                if wins {
                    return index
                }
            }
        }

        if board[4].isEmpty {
            return 4
        }

        let available = (0..<9).filter {
            board[$0].isEmpty
        }

        return available.first
    }

    func winningCombination(for player: String) -> [Int]? {
        let combinations = [
            [0,1,2], [3,4,5], [6,7,8],
            [0,3,6], [1,4,7], [2,5,8],
            [0,4,8], [2,4,6]
        ]

        for combo in combinations {
            if combo.allSatisfy({ board[$0] == player }) {
                return combo
            }
        }

        return nil
    }

    func checkWinner() -> Bool {
        guard let combo = winningCombination(for: currentPlayer) else {
            return false
        }

        highlightWinningCells(combo)
        return true
    }

    func highlightWinningCells(_ indexes: [Int]) {
        let color = currentPlayer == "X"
            ? UIColor.cyan
            : UIColor.orange

        for index in indexes {
            let button = buttons[index]

            UIView.animate(
                withDuration: 0.3,
                animations: {
                    button.backgroundColor = color.withAlphaComponent(0.35)
                    button.transform = CGAffineTransform(
                        scaleX: 1.08,
                        y: 1.08
                    )
                }
            )
        }
    }

    @objc func confirmResetScore() {
        let alert = UIAlertController(
            title: "Reset Score",
            message: "Hapus semua catatan skor?",
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(
            title: "Batal",
            style: .cancel
        ))

        alert.addAction(UIAlertAction(
            title: "Reset",
            style: .destructive,
            handler: { _ in
                self.resetScores()
            }
        ))

        present(alert, animated: true)
    }

    func updateStatistics() {
        statisticsLabel.text =
            "X Wins: \\(winsX)  |  O Wins: \\(winsO)\nDraws: \\(draws)"
    }

    func resetScores() {
        scoreX = 0
        scoreO = 0

        UserDefaults.standard.set(0, forKey: "scoreX")
        UserDefaults.standard.set(0, forKey: "scoreO")
        winsX = 0
        winsO = 0
        draws = 0

        UserDefaults.standard.set(0, forKey: "winsX")
        UserDefaults.standard.set(0, forKey: "winsO")
        UserDefaults.standard.set(0, forKey: "draws")

        updateStatistics()

        scoreLabel.text = "X: 0       O: 0"
    }

    @objc func resetGame() {
        board = Array(repeating: "", count: 9)
        currentPlayer = "X"

        for button in buttons {
            button.setTitle("", for: .normal)
            button.isEnabled = true
            button.alpha = 1.0
            button.transform = .identity
        }

        statusLabel.text = "TIC TAC TOE"
    }
}
