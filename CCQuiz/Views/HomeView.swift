import SwiftUI

struct HomeView: View {
    @EnvironmentObject var progressViewModel: ProgressViewModel
    @State var showQuiz = false
    @State var showProgress = false
    @State var showSettings = false
    @State var selectedTimePerQuestion = 30

    var body: some View {
        ZStack {
            AppTheme.background.ignoresSafeArea()

            NavigationStack {
                VStack(spacing: 20) {
                    VStack(spacing: 8) {
                        Text("Claude Code")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(AppTheme.textPrimary)
                        Text("Quiz Master")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(AppTheme.accent)
                    }
                    .padding(.top, 24)

                    VStack(spacing: 12) {
                        StatsCard(
                            icon: "📊",
                            label: "Rounds Played",
                            value: "\(progressViewModel.progress.totalRoundsPlayed)"
                        )

                        StatsCard(
                            icon: "🎯",
                            label: "Accuracy",
                            value: "\(Int(progressViewModel.progress.lifetimeAccuracy * 100))%"
                        )

                        StatsCard(
                            icon: "🏆",
                            label: "Best Score",
                            value: "\(progressViewModel.progress.bestScore)"
                        )
                    }

                    Spacer()

                    VStack(spacing: 12) {
                        NavigationLink(destination: QuizView(viewModel: QuizViewModel(timePerQuestion: selectedTimePerQuestion)).environmentObject(progressViewModel)) {
                            HStack {
                                Image(systemName: "play.circle.fill")
                                Text("Start Quiz")
                            }
                            .font(.system(size: 16, weight: .semibold))
                            .frame(maxWidth: .infinity)
                            .padding(12)
                            .background(AppTheme.accent)
                            .foregroundColor(.black)
                            .cornerRadius(8)
                        }

                        NavigationLink(destination: ProgressView().environmentObject(progressViewModel)) {
                            HStack {
                                Image(systemName: "chart.bar.fill")
                                Text("View Progress")
                            }
                            .font(.system(size: 16, weight: .semibold))
                            .frame(maxWidth: .infinity)
                            .padding(12)
                            .background(AppTheme.surfaceLight)
                            .foregroundColor(AppTheme.textPrimary)
                            .cornerRadius(8)
                        }

                        NavigationLink(destination: SettingsView(selectedTimePerQuestion: $selectedTimePerQuestion)) {
                            HStack {
                                Image(systemName: "gear")
                                Text("Settings")
                            }
                            .font(.system(size: 16, weight: .semibold))
                            .frame(maxWidth: .infinity)
                            .padding(12)
                            .background(AppTheme.surfaceLight)
                            .foregroundColor(AppTheme.textPrimary)
                            .cornerRadius(8)
                        }
                    }

                    Spacer()
                        .frame(height: 8)
                }
                .padding(16)
            }
        }
    }
}

struct StatsCard: View {
    let icon: String
    let label: String
    let value: String

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(icon)
                    .font(.system(size: 20))
                Text(label)
                    .font(.caption)
                    .foregroundColor(AppTheme.textSecondary)
            }

            Spacer()

            Text(value)
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(AppTheme.accent)
        }
        .padding(12)
        .background(AppTheme.surface)
        .cornerRadius(8)
    }
}

#Preview {
    HomeView()
        .environmentObject(ProgressViewModel())
}
