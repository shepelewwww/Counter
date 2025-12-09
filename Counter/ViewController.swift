import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var labelCount: UILabel!
    @IBOutlet weak var titleTextView: UITextView!
    var count = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        labelCount.text = "0"
        titleTextView.text = "История изменений"
    }
    
    private func currentDateString() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        return formatter.string(from: Date())
    }
    
    
    @IBAction func buttonPlus(_ sender: Any) {
        count += 1
        labelCount.text = "\(count)"
        titleTextView.text = "\(currentDateString())\nЗначение изменено на +1"
    }
    
    @IBAction func buttonMinus(_ sender: Any) {
        if count > 0 {
            count -= 1
            labelCount.text = "\(count)"
            titleTextView.text = "\(currentDateString())\nЗначение изменено на -1"
        } else {
            titleTextView.text = "\(currentDateString())\nПопытка уменьшить значение счётчика ниже 0"
        }
    }
    
    @IBAction func refreshButton(_ sender: Any) {
        count = 0
        labelCount.text = "\(count)"
        titleTextView.text = "\(currentDateString())\nЗначение сброшено"
    }
}

