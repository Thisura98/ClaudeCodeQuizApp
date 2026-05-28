import Foundation

struct GameProgress: Codable {
    var totalRoundsPlayed: Int = 0
    var totalQuestionsAnswered: Int = 0
    var totalCorrect: Int = 0
    var bestScore: Int = 0
    var bestStreak: Int = 0
    var history: [RoundResult] = []
    var unlockedBadges: [Badge] = []

    var lifetimeAccuracy: Double {
        guard totalQuestionsAnswered > 0 else { return 0 }
        return Double(totalCorrect) / Double(totalQuestionsAnswered)
    }
}

struct RoundResult: Codable, Identifiable {
    let id: UUID
    let date: Date
    let score: Int
    let accuracy: Double
    let maxStreak: Int
    let duration: TimeInterval
}

enum Badge: String, Codable, CaseIterable {
    case firstRound = "First Timer"
    case perfectRound = "Perfect 20"
    case streakFive = "On Fire"
    case streakTen = "Unstoppable"
    case speedDemon = "Speed Demon"
    case tenRounds = "Dedicated"
    case accuracy90 = "Sharp Mind"

    var description: String {
        switch self {
        case .firstRound:
            return "Complete your first quiz round"
        case .perfectRound:
            return "Answer all 20 questions correctly"
        case .streakFive:
            return "Get 5 consecutive correct answers"
        case .streakTen:
            return "Get 10 consecutive correct answers"
        case .speedDemon:
            return "Average under 10 seconds per correct answer"
        case .tenRounds:
            return "Complete 10 quiz rounds"
        case .accuracy90:
            return "Achieve 90%+ lifetime accuracy"
        }
    }

    var icon: String {
        switch self {
        case .firstRound: return "🌟"
        case .perfectRound: return "🏆"
        case .streakFive: return "🔥"
        case .streakTen: return "⚡"
        case .speedDemon: return "🚀"
        case .tenRounds: return "📚"
        case .accuracy90: return "🧠"
        }
    }
}
