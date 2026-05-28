import SwiftUI
import Combine

class ProgressViewModel: ObservableObject {
    @Published var progress: GameProgress = GameProgress()
    private let progressKey = "gameProgress"

    init() {
        loadProgress()
    }

    func loadProgress() {
        if let data = UserDefaults.standard.data(forKey: progressKey),
           let decoded = try? JSONDecoder().decode(GameProgress.self, from: data) {
            progress = decoded
        }
    }

    func saveProgress() {
        if let encoded = try? JSONEncoder().encode(progress) {
            UserDefaults.standard.set(encoded, forKey: progressKey)
        }
    }

    func addRoundResult(_ result: RoundResult) {
        progress.totalRoundsPlayed += 1
        progress.history.insert(result, at: 0)
        if progress.history.count > 50 {
            progress.history.removeLast()
        }

        progress.totalQuestionsAnswered += 20
        progress.totalCorrect += Int(Double(20) * result.accuracy)
        progress.bestScore = max(progress.bestScore, result.score)
        progress.bestStreak = max(progress.bestStreak, result.maxStreak)

        checkAndUnlockBadges()
        saveProgress()
    }

    private func checkAndUnlockBadges() {
        if progress.totalRoundsPlayed == 1 && !progress.unlockedBadges.contains(.firstRound) {
            progress.unlockedBadges.append(.firstRound)
        }

        if let lastRound = progress.history.first {
            if lastRound.accuracy == 1.0 && !progress.unlockedBadges.contains(.perfectRound) {
                progress.unlockedBadges.append(.perfectRound)
            }

            if lastRound.maxStreak >= 5 && !progress.unlockedBadges.contains(.streakFive) {
                progress.unlockedBadges.append(.streakFive)
            }

            if lastRound.maxStreak >= 10 && !progress.unlockedBadges.contains(.streakTen) {
                progress.unlockedBadges.append(.streakTen)
            }

            let correctAnswers = Int(Double(20) * lastRound.accuracy)
            let avgTime = lastRound.duration / 20
            if correctAnswers > 0 && avgTime < 10 && !progress.unlockedBadges.contains(.speedDemon) {
                progress.unlockedBadges.append(.speedDemon)
            }
        }

        if progress.totalRoundsPlayed >= 10 && !progress.unlockedBadges.contains(.tenRounds) {
            progress.unlockedBadges.append(.tenRounds)
        }

        if progress.lifetimeAccuracy >= 0.9 && !progress.unlockedBadges.contains(.accuracy90) {
            progress.unlockedBadges.append(.accuracy90)
        }
    }
}
