struct Questionbrain {
    
    let quiz = [
        Question(question: "The Earth revolves around the Sun.", answer: true),
        Question(question: "There are 25 hours in a day.", answer: false),
        Question(question: "Water freezes at 0 degrees Celsius.", answer: true),
        Question(question: "The capital of France is Berlin.", answer: false),
        Question(question: "Humans need oxygen to survive.", answer: true),
        
        Question(question: "The human body has 206 bones.", answer: true),
        Question(question: "The Pacific Ocean is the largest ocean on Earth.", answer: true),
        Question(question: "Light travels faster than sound.", answer: true),
        Question(question: "The Sun is a planet.", answer: false),
        Question(question: "Mount Everest is the tallest mountain in the world.", answer: true),
        
        Question(question: "Bananas grow on trees.", answer: false),
        Question(question: "Sharks are mammals.", answer: false),
        Question(question: "The chemical symbol for gold is Au.", answer: true),
        Question(question: "A triangle has four sides.", answer: false),
        Question(question: "The Moon is a star.", answer: false),
        
        Question(question: "Python is a programming language.", answer: true),
        Question(question: "Swift was developed by Apple.", answer: true),
        Question(question: "The Sahara is the largest desert in the world.", answer: true),
        Question(question: "Fish can breathe out of water like humans.", answer: false),
        Question(question: "An octagon has eight sides.", answer: true)
    ]
    
    var questionNumber = 0
    var score = 0

    func getQuestionText() -> String {
        return quiz[questionNumber].question
    }

    func getAnswer() -> Bool {
        return quiz[questionNumber].answer
    }

    mutating func checkAnswer(_ userAnswer: Bool) -> Bool {
        if userAnswer == quiz[questionNumber].answer {
            score += 1
            return true
        }
        return false
    }

    func getProgress() -> Float {
        return Float(questionNumber + 1) / Float(quiz.count)
    }

    mutating func nextQuestion() {
        if questionNumber + 1 < quiz.count {
            questionNumber += 1
        }
    }

    func isFinished() -> Bool {
        return questionNumber == quiz.count - 1
    }

    mutating func reset() {
        questionNumber = 0
        score = 0
    }
}
