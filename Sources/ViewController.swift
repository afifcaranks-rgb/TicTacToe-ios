import UIKit

class ViewController: UIViewController {

    var currentPlayer = "X"
    var board = Array(repeating: "", count: 9)
    var buttons: [UIButton] = []

    let statusLabel = UILabel()
    let resetButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = UIColor(
            red: 0.07,
            green: 0.10,
            blue: 0.20,
            alpha: 1
        )

        setupGame()
    }

    func setupGame() {
        statusLabel.text = "TIC TAC TOE"
        statusLabel.textColor = .white
        statusLabel.font = UIFont.boldSystemFont(ofSize: 30)
        statusLabel.textAlignment = .center
        statusLabel.frame = CGRect(x: 20, y: 70,
                                   width: view.bounds.width - 40,
                                   height: 50)

        view.addSubview(statusLabel)

        let size: CGFloat = 95
        let gap: CGFloat = 10
        let startX = (view.bounds.width - (size * 3 + gap * 2)) / 2

        for i in 0..<9 {
            let button = UIButton(type: .system)

            let row = i / 3
            let col = i % 3

            button.frame = CGRect(
                x: startX + CGFloat(col) * (size + gap),
                y: 190 + CGFloat(row) * (size + gap),
                width: size,
                height: size
            )

            button.backgroundColor = UIColor(
                red: 0.16, green: 0.23,
                blue: 0.39, alpha: 1
            )

            button.setTitleColor(.white, for: .normal)
            button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 45)
            button.tag = i
            button.addTarget(self,
                             action: #selector(playMove(_:)),
                             for: .touchUpInside)

            view.addSubview(button)
            buttons.append(button)
        }

        resetButton.frame = CGRect(
            x: 40,
            y: 540,
            width: view.bounds.width - 80,
            height: 55
        )

        resetButton.setTitle("PLAY AGAIN", for: .normal)
        resetButton.backgroundColor = .cyan
        resetButton.setTitleColor(.black, for: .normal)
        resetButton.addTarget(self,
                              action: #selector(resetGame),
                              for: .touchUpInside)

        view.addSubview(resetButton)
    }

    @objc func playMove(_ sender: UIButton) {
        let index = sender.tag

        if !board[index].isEmpty {
            return
        }

        board[index] = currentPlayer
        sender.setTitle(currentPlayer, for: .normal)

        if checkWinner() {
            statusLabel.text = currentPlayer + " WINS!"
            buttons.forEach { $0.isEnabled = false }
            return
        }

        if !board.contains("") {
            statusLabel.text = "DRAW!"
            return
        }

        currentPlayer = currentPlayer == "X" ? "O" : "X"
        statusLabel.text = "TURN: " + currentPlayer
    }

    func checkWinner() -> Bool {
        let wins = [
            [0,1,2], [3,4,5], [6,7,8],
            [0,3,6], [1,4,7], [2,5,8],
            [0,4,8], [2,4,6]
        ]

        return wins.contains {
            board[$0[0]] == currentPlayer &&
            board[$0[1]] == currentPlayer &&
            board[$0[2]] == currentPlayer
        }
    }

    @objc func resetGame() {
        board = Array(repeating: "", count: 9)
        currentPlayer = "X"

        for button in buttons {
            button.setTitle("", for: .normal)
            button.isEnabled = true
        }

        statusLabel.text = "TIC TAC TOE"
    }
}
