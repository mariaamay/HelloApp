import UIKit

final class HelloViewController: UIViewController {
    private var helloLabel: UILabel = {
        let label = UILabel()
        label.text = "Hello!"
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 32, weight: .bold)
        label.numberOfLines = 0
        return label
    }()
    
    private var acquitanceButton: UIButton = {
        let btn = UIButton()
        btn.setTitle("Get acquainted!", for: .normal)
        btn.configuration = .prominentGlass()
        return btn
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()
    }
    
    private func setupUI() {
        setupHelloLabel()
        setupAcquitanceButton()
    }
    
    private func setupHelloLabel() {
        view.addSubview(helloLabel)
        helloLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            helloLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            helloLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -60),
            helloLabel.widthAnchor.constraint(lessThanOrEqualTo: view.widthAnchor, multiplier: 0.8)
        ])
    }
    
    private func setupAcquitanceButton() {
        view.addSubview(acquitanceButton)
        acquitanceButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            acquitanceButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            acquitanceButton.topAnchor.constraint(equalTo: helloLabel.bottomAnchor, constant: 100)
        ])
        
        acquitanceButton.addAction(
            UIAction { [weak self] _ in
                self?.acquitanceButtonTapped()
            },
            for: .touchUpInside
        )
    }
    
    private func acquitanceButtonTapped() {
        let vc = NameViewController()
        vc.delegate = self
        navigationController?.pushViewController(vc, animated: true)
    }
}

extension HelloViewController: NameViewControllerDelegate {
    func didEnterName(_ name: String) {
        self.helloLabel.text = "Hello, \(name)!"
    }
}

