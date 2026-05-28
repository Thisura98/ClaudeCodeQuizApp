import SwiftUI

struct QuestionCardView: View {
    let question: Question
    let isAnswered: Bool
    let selectedIndex: Int?
    let onSelectAnswer: (Int) -> Void

    var body: some View {
        VStack(spacing: 16) {
            Text(question.text)
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(AppTheme.textPrimary)
                .lineLimit(nil)
                .frame(maxWidth: .infinity, alignment: .leading)

            VStack(spacing: 12) {
                ForEach(0..<question.options.count, id: \.self) { index in
                    OptionButton(
                        title: question.options[index],
                        isSelected: selectedIndex == index,
                        isCorrect: index == question.correctIndex,
                        showResult: isAnswered,
                        action: {
                            if !isAnswered {
                                onSelectAnswer(index)
                            }
                        }
                    )
                }
            }

            if isAnswered {
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: selectedIndex == question.correctIndex ? "checkmark.circle.fill" : "xmark.circle.fill")
                            .foregroundColor(selectedIndex == question.correctIndex ? AppTheme.correct : AppTheme.wrong)
                        Text(selectedIndex == question.correctIndex ? "Correct!" : "Incorrect")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(selectedIndex == question.correctIndex ? AppTheme.correct : AppTheme.wrong)
                    }

                    Text(question.explanation)
                        .font(.system(size: 14))
                        .foregroundColor(AppTheme.textSecondary)
                        .lineLimit(nil)
                }
                .padding(12)
                .background(AppTheme.surfaceLight)
                .cornerRadius(8)
            }
        }
        .padding(16)
        .background(AppTheme.surface)
        .cornerRadius(12)
        .fixedSize(horizontal: false, vertical: true)
    }
}

struct OptionButton: View {
    let title: String
    let isSelected: Bool
    let isCorrect: Bool
    let showResult: Bool
    let action: () -> Void

    var backgroundColor: Color {
        if !showResult && isSelected {
            return AppTheme.accent.opacity(0.2)
        }
        if showResult && isCorrect {
            return AppTheme.correct.opacity(0.2)
        }
        if showResult && isSelected && !isCorrect {
            return AppTheme.wrong.opacity(0.2)
        }
        return AppTheme.surfaceLight
    }

    var borderColor: Color {
        if !showResult && isSelected {
            return AppTheme.accent
        }
        if showResult && isCorrect {
            return AppTheme.correct
        }
        if showResult && isSelected && !isCorrect {
            return AppTheme.wrong
        }
        return AppTheme.surface
    }

    var body: some View {
        Button(action: action) {
            HStack {
                Text(title)
                    .font(.system(size: 16, weight: .regular))
                    .foregroundColor(AppTheme.textPrimary)
                    .lineLimit(nil)
                    .multilineTextAlignment(.leading)

                Spacer()

                if showResult {
                    Image(systemName: isCorrect ? "checkmark.circle.fill" : isSelected ? "xmark.circle.fill" : "circle")
                        .foregroundColor(isCorrect ? AppTheme.correct : isSelected ? AppTheme.wrong : AppTheme.textSecondary)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(12)
            .background(backgroundColor)
            .cornerRadius(8)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(borderColor, lineWidth: 2)
            )
        }
        .disabled(showResult)
    }
}

#Preview {
    QuestionCardView(
        question: questionBank[1],
        isAnswered: false,
        selectedIndex: nil,
        onSelectAnswer: { _ in }
    )
    .padding()
}
