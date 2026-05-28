import SwiftUI
import Combine

class QuizViewModel: ObservableObject {
    @Published var session: QuizSession
    @Published var timeRemaining: Int
    @Published var isAnswered: Bool = false
    @Published var selectedIndex: Int? = nil
    @Published var showFeedback: Bool = false

    private var timer: AnyCancellable?
    private let timePerQuestion: Int

    init(timePerQuestion: Int = 30, questionId: Int? = nil) {
        self.timePerQuestion = timePerQuestion
        let questions = questionId == nil ? questionBank.shuffled().prefix(20).map { $0 } : [questionBank[questionId!]]
        self.session = QuizSession(
            questions: Array(questions),
            timePerQuestion: timePerQuestion,
            startTime: Date()
        )
        self.timeRemaining = timePerQuestion
        startTimer()
    }

    func startTimer() {
        timer = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.updateTimer()
            }
    }

    private func updateTimer() {
        if timeRemaining > 0 {
            timeRemaining -= 1
        } else {
            submitAnswer(nil)
        }
    }

    func submitAnswer(_ index: Int?) {
        isAnswered = true
        selectedIndex = index
        timer?.cancel()

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { [weak self] in
            self?.showFeedback = true
        }
    }

    func nextQuestion() {
        if session.isComplete {
            return
        }

        session.submitAnswer(selectedIndex ?? -1)
        selectedIndex = nil
        isAnswered = false
        showFeedback = false
        timeRemaining = timePerQuestion
        startTimer()
    }

    var isLastQuestion: Bool {
        session.currentIndex == session.questions.count - 1
    }
}
