//
//  ViewController.swift
//  Quizler
//
//  Created by Muhammad Rehan Yousaf on 07/05/2026.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var Questionlabel: UILabel!
    @IBOutlet weak var TrueButton: UIButton!
    @IBOutlet weak var FalseButton: UIButton!
    @IBOutlet weak var ProgressView: UIProgressView!
    
    
    var quizBrain = Questionbrain()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        TrueButton.layer.borderWidth = 2
            TrueButton.layer.borderColor = UIColor.white.cgColor
            TrueButton.layer.cornerRadius = 10

            FalseButton.layer.borderWidth = 2
            FalseButton.layer.borderColor = UIColor.white.cgColor
            FalseButton.layer.cornerRadius = 10
            UpdateUI()
    }
    
    
    @IBAction func Buttonpressed(_ sender: UIButton) {
        let userAnswer = sender.currentTitle == "True"
            
            let isCorrect = quizBrain.checkAnswer(userAnswer)
            
            if isCorrect {
                sender.backgroundColor = .green
            } else {
                sender.backgroundColor = .red
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                
                if self.quizBrain.questionNumber == self.quizBrain.quiz.count - 1 {
                    self.goToResultScreen()
                } else {
                    self.quizBrain.nextQuestion()
                    self.UpdateUI()
                }
                
                sender.backgroundColor = .clear
            }

    }
    
    func UpdateUI(){
        Questionlabel.text = quizBrain.getQuestionText()
        ProgressView.progress = quizBrain.getProgress()
    }
    
    
    func goToResultScreen() {
        performSegue(withIdentifier: "goToResult", sender: self)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        
        if segue.identifier == "goToResult" {
               let destination = segue.destination as! ResulViewController
               
               destination.finalScore = quizBrain.score
               destination.totalQuestions = quizBrain.quiz.count
               
               destination.onRestart = {
                   self.quizBrain.reset()
                   self.UpdateUI()
               }
           }

    }
    
    
    

}

