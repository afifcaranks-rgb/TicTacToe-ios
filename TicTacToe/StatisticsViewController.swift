import UIKit

class StatisticsViewController: UIViewController {

    var winsX = 0
    var winsO = 0
    var draws = 0

    let titleLabel = UILabel()
    let winsXLabel = UILabel()
    let winsOLabel = UILabel()
    let drawsLabel = UILabel()
    let backButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = UIColor(
            red: 0.04, green: 0.07, blue: 0.15, alpha: 1
        )

        setupInterface()
    }

    func setupInterface() {
        titleLabel.text = "STATISTICS"
        titleLabel.textColor = .cyan
        titleLabel.font = UIFont.boldSystemFont(ofSize: 30)
        titleLabel.textAlignment = .center

        winsXLabel.text = "X WINS: \(winsX)"
        winsOLabel.text = "O WINS: \(winsO)"
        drawsLabel.text = "DRAWS: \(draws)"

        let labels = [winsXLabel, winsOLabel, drawsLabel]

        for label in labels {
            label.textColor = .white
            label.font = UIFont.boldSystemFont(ofSize: 22)
            label.textAlignment = .center
        }

        backButton.setTitle("BACK", for: .normal)
        backButton.setTitleColor(.cyan, for: .normal)
        backButton.backgroundColor = .darkGray
        backButton.layer.cornerRadius = 12
        backButton.addTarget(
            self,
            action: #selector(closePage),
            for: .touchUpInside
        )

        let stack = UIStackView(arrangedSubviews: [
            titleLabel,
            winsXLabel,
            winsOLabel,
            drawsLabel
        ])

        stack.axis = .vertical
        stack.alignment = .fill
        stack.spacing = 28
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)
        view.addSubview(backButton)

        backButton.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 25),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -25),

            backButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            backButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            backButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            backButton.heightAnchor.constraint(equalToConstant: 48)
        ])
    }

    @objc func closePage() {
        dismiss(animated: true)
    }
}
