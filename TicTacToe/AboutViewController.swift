import UIKit

class AboutViewController: UIViewController {

    let backButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = UIColor(
            red: 0.04, green: 0.07, blue: 0.15, alpha: 1
        )

        setupAbout()
        setupBackButton()
    }

    func setupAbout() {
        let titleLabel = UILabel()
        titleLabel.text = "TIC TAC TOE"
        titleLabel.textColor = .cyan
        titleLabel.font = UIFont.boldSystemFont(ofSize: 32)
        titleLabel.textAlignment = .center

        let versionLabel = UILabel()
        versionLabel.text = "Version 1.0"
        versionLabel.textColor = .white
        versionLabel.font = UIFont.systemFont(ofSize: 18)
        versionLabel.textAlignment = .center

        let developerLabel = UILabel()
        developerLabel.text = "Developed by AFIFI"
        developerLabel.textColor = .white
        developerLabel.font = UIFont.systemFont(ofSize: 17)
        developerLabel.textAlignment = .center

        let copyrightLabel = UILabel()
        copyrightLabel.text = "© 2026 AFIFI. All rights reserved."
        copyrightLabel.textColor = .lightGray
        copyrightLabel.font = UIFont.systemFont(ofSize: 12)
        copyrightLabel.textAlignment = .center

        let platformLabel = UILabel()
        platformLabel.text = "Made for iPhone 6"
        platformLabel.textColor = .lightGray
        platformLabel.font = UIFont.systemFont(ofSize: 15)
        platformLabel.textAlignment = .center

        let stack = UIStackView(arrangedSubviews: [
            titleLabel,
            versionLabel,
            developerLabel,
            platformLabel
        ])

        stack.axis = .vertical
        stack.spacing = 22
        stack.alignment = .fill

        stack.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            stack.heightAnchor.constraint(equalToConstant: 230)
        ])

        view.addSubview(stack)
    }
}
