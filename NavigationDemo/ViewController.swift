

import UIKit

class ViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = "First Screen"
        
        let button = UIButton(type: .system)
        button.setTitle("Push Second Screen", for: .normal)
        button.addTarget(self, action: #selector(pushSecond), for: .touchUpInside)
        
        button.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(button)
        
        NSLayoutConstraint.activate([
            button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
    
    @objc func pushSecond() {
        let secondVC = SecondViewController()
        secondVC.message = "Hello from First Screen"
        navigationController?.pushViewController(secondVC, animated: true)
    }
}

