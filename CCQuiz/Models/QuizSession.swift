import Foundation

struct QuizSession {
    var questions: [Question]
    var currentIndex: Int = 0
    var score: Int = 0
    var streak: Int = 0
    var maxStreak: Int = 0
    var answers: [Int?] = []
    var timePerQuestion: Int
    var startTime: Date

    var currentQuestion: Question {
        guard currentIndex < questions.count else { return questions[0] }
        return questions[currentIndex]
    }

    var progress: Double {
        guard questions.count > 0 else { return 0 }
        return Double(currentIndex + 1) / Double(questions.count)
    }

    var accuracy: Double {
        let answered = answers.filter { $0 != nil }
        guard answered.count > 0 else { return 0 }
        let correct = zip(questions.prefix(answered.count), answers).filter { q, a in
            a == q.correctIndex
        }.count
        return Double(correct) / Double(answered.count)
    }

    mutating func submitAnswer(_ chosenIndex: Int) {
        answers.append(chosenIndex)

        if chosenIndex == currentQuestion.correctIndex {
            let basePoints = 10
            let timeBonus = max(0, (timePerQuestion * 5) / timePerQuestion)

            let streakMultiplier: Double
            if streak >= 10 {
                streakMultiplier = 3.0
            } else if streak >= 5 {
                streakMultiplier = 2.0
            } else if streak >= 3 {
                streakMultiplier = 1.5
            } else {
                streakMultiplier = 1.0
            }

            let points = Int(Double(basePoints + timeBonus) * streakMultiplier)
            score += points
            streak += 1
            maxStreak = max(maxStreak, streak)
        } else {
            streak = 0
        }

        currentIndex += 1
    }

    var isComplete: Bool {
        currentIndex >= questions.count
    }
}
