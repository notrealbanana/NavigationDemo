
import UIKit

class SecondViewController: UIViewController {
    
    var message: String?

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemGray5
        title = "Second Screen"
        print(message ?? "No message")
    }
}
