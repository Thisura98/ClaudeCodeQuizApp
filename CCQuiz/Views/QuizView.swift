import SwiftUI

struct QuizView: View {
    @StateObject var viewModel: QuizViewModel
    @EnvironmentObject var progressViewModel: ProgressViewModel
    @State var showResults = false

    var body: some View {
        ZStack {
            AppTheme.background.ignoresSafeArea()

            if !showResults {
                VStack(spacing: 16) {
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Question \(viewModel.session.currentIndex + 1)/20")
                                .font(.caption)
                                .foregroundColor(AppTheme.textSecondary)
                            
//                            ProgressView(value: viewModel.session.progress)
//                                .tint(AppTheme.accent)
                        }

                        VStack(alignment: .trailing) {
                            Text("\(viewModel.session.score)")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(AppTheme.accent)
                            Text("points")
                                .font(.caption)
                                .foregroundColor(AppTheme.textSecondary)
                        }
                    }
                    .padding(16)
                    .background(AppTheme.surface)
                    .cornerRadius(8)

                    HStack(spacing: 16) {
                        if viewModel.session.streak > 0 {
                            VStack(spacing: 4) {
                                Text("🔥")
                                    .font(.system(size: 24))
                                Text("\(viewModel.session.streak)")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(AppTheme.streak)
                                Text("streak")
                                    .font(.caption2)
                                    .foregroundColor(AppTheme.textSecondary)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(12)
                            .background(AppTheme.surface)
                            .cornerRadius(8)
                        }

                        TimerRingView(
                            timeRemaining: viewModel.timeRemaining,
                            totalTime: viewModel.session.timePerQuestion
                        )
                        .frame(maxHeight: 300)
                        .aspectRatio(1, contentMode: .fit)
//                        .frame(minWidth: 100, maxWidth: 300)
                    }

                    QuestionCardView(
                        question: viewModel.session.currentQuestion,
                        isAnswered: viewModel.isAnswered,
                        selectedIndex: viewModel.selectedIndex,
                        onSelectAnswer: { index in
                            viewModel.submitAnswer(index)
                        }
                    )
                    .layoutPriority(1)
                    .frame(maxHeight: .infinity)

                    Spacer()

                    if viewModel.isAnswered {
                        Button(action: {
                            if viewModel.session.isComplete {
                                let result = RoundResult(
                                    id: UUID(),
                                    date: Date(),
                                    score: viewModel.session.score,
                                    accuracy: viewModel.session.accuracy,
                                    maxStreak: viewModel.session.maxStreak,
                                    duration: Date().timeIntervalSince(viewModel.session.startTime)
                                )
                                progressViewModel.addRoundResult(result)
                                showResults = true
                            } else {
                                viewModel.nextQuestion()
                            }
                        }) {
                            HStack {
                                Text(viewModel.session.isComplete ? "See Results" : "Next Question")
                                Image(systemName: "arrow.right")
                            }
                            .font(.system(size: 16, weight: .semibold))
                            .frame(maxWidth: .infinity)
                            .padding(12)
                            .background(AppTheme.accent)
                            .foregroundColor(.black)
                            .cornerRadius(8)
                        }
                    } else {
                        Text("Choose an answer")
                            .font(.caption)
                            .foregroundColor(AppTheme.textSecondary)
                    }

                    Spacer()
                        .frame(height: 8)
                }
                .padding(16)
            } else {
                ResultsView(session: viewModel.session)
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    QuizView(viewModel: QuizViewModel(timePerQuestion: 2, questionId: 1))
        .environmentObject(ProgressViewModel())
}
