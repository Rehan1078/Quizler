//
//  ResulViewController.swift
//  Quizler
//
//  Created by Muhammad Rehan Yousaf on 08/05/2026.
//

import UIKit

class ResulViewController: UIViewController {
    var finalScore: Int = 0
    var totalQuestions: Int = 0

    var onRestart: (() -> Void)?
    
    @IBOutlet weak var resultLabel: UILabel!
    @IBOutlet weak var Playagainbutton: UIButton!
    override func viewDidLoad() {
            super.viewDidLoad()

            resultLabel.text = "Good Job!\nYour score is \(finalScore) out of \(totalQuestions)"
        }

    @IBAction func PlayAgain(_ sender: UIButton) {
        dismiss(animated: true)
                onRestart?()
        
    }
}
