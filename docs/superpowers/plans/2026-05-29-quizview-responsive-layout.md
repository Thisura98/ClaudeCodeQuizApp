# QuizView Responsive Layout Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Fix QuizView layout so the question card is always fully visible with no truncation, timer ring dynamically resizes to accommodate content, and the "Next Question" button is always accessible.

**Architecture:** Remove the `fixedSize` constraint on QuestionCardView to allow it to expand and fill available space. Adjust TimerRingView frame constraints from (100-300pt) to (80-200pt) so it scales down when needed. Restructure QuizView's VStack layout to prioritize the question card and ensure proper space allocation.

**Tech Stack:** SwiftUI, iOS 15+

---

## File Structure

**Files to modify:**
- `CCQuiz/Views/TimerRingView.swift` — Update frame constraints
- `CCQuiz/Views/QuestionCardView.swift` — Remove fixedSize, allow expansion
- `CCQuiz/Views/QuizView.swift` — Restructure layout hierarchy and spacing

**No new files needed.**

---

## Task 1: Update TimerRingView Frame Constraints

**Files:**
- Modify: `CCQuiz/Views/TimerRingView.swift:59`

**Steps:**

- [ ] **Step 1: Update the TimerRingView frame modifier**

Currently at line 59, the frame is:
```swift
.frame(minHeight: 100, maxHeight: 300)
```

Change it to:
```swift
.frame(minHeight: 80, maxHeight: 200)
```

**Context:** This reduces the maximum height from 300pt to 200pt and minimum from 100pt to 80pt. The timer ring will now shrink when the question card needs more space, but remain prominent (200pt) when space allows.

- [ ] **Step 2: Commit the change**

```bash
cd /Users/thisuradodangoda/Development/iOS\ Tests/ClaudeTestiOSApp/CCQuiz
git add CCQuiz/Views/TimerRingView.swift
git commit -m "refactor: adjust timer ring frame constraints to 80-200pt for responsive layout"
```

---

## Task 2: Update QuestionCardView to Allow Expansion

**Files:**
- Modify: `CCQuiz/Views/QuestionCardView.swift:56`

**Steps:**

- [ ] **Step 1: Remove fixedSize modifier from QuestionCardView**

Currently at line 56, the closing brace has:
```swift
.fixedSize(horizontal: false, vertical: true)
```

Remove this line entirely. The code should now read:
```swift
        }
        .padding(16)
        .background(AppTheme.surface)
        .cornerRadius(12)
    }
}
```

**Context:** The `fixedSize(vertical: true)` constraint forces the card to only take the space it naturally needs. Removing it allows the card to expand when given `maxHeight: .infinity` in QuizView.

- [ ] **Step 2: Verify the file looks correct**

After removal, lines 52-57 should look like:
```swift
        }
        .padding(16)
        .background(AppTheme.surface)
        .cornerRadius(12)
    }
}

struct OptionButton: View {
```

- [ ] **Step 3: Commit the change**

```bash
cd /Users/thisuradodangoda/Development/iOS\ Tests/ClaudeTestiOSApp/CCQuiz
git add CCQuiz/Views/QuestionCardView.swift
git commit -m "refactor: remove fixedSize constraint to allow question card expansion"
```

---

## Task 3: Restructure QuizView Layout

**Files:**
- Modify: `CCQuiz/Views/QuizView.swift:13-112`

**Steps:**

- [ ] **Step 1: Replace the entire VStack layout**

Replace the current VStack (lines 13-112) with the restructured layout below. This changes how space is allocated:

```swift
            if !showResults {
                VStack(spacing: 16) {
                    // Header: Question counter and score
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Question \(viewModel.session.currentIndex + 1)/20")
                                .font(.caption)
                                .foregroundColor(AppTheme.textSecondary)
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

                    // Timer and Streak section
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
                        .frame(minHeight: 80, maxHeight: 200)
                    }

                    // Question Card - takes remaining space
                    QuestionCardView(
                        question: viewModel.session.currentQuestion,
                        isAnswered: viewModel.isAnswered,
                        selectedIndex: viewModel.selectedIndex,
                        onSelectAnswer: { index in
                            viewModel.submitAnswer(index)
                        }
                    )
                    .frame(maxHeight: .infinity)

                    // Next/Results button section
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
                }
                .padding(16)
            } else {
                ResultsView(session: viewModel.session)
            }
```

**Key changes:**
- Removed `.layoutPriority(1)` from QuestionCardView (line 71 was removed as it's redundant with maxHeight: .infinity)
- Removed the `.frame(maxHeight: .infinity)` line after layoutPriority and consolidated it into one `.frame(maxHeight: .infinity)` on the question card
- Removed both `Spacer()` elements (lines 74 and 110) that were pushing content around
- Simplified the timer ring frame to match the new constraints
- The question card now explicitly gets `maxHeight: .infinity`, allowing it to expand and push the timer ring down to its minimum

- [ ] **Step 2: Verify the structure is correct**

Check that:
- The HStack with Streak and TimerRingView is intact (lines 26-36 in new code)
- QuestionCardView has `.frame(maxHeight: .infinity)` (line 43)
- No `Spacer()` elements exist between the question card and button
- The button section is properly formatted

- [ ] **Step 3: Commit the changes**

```bash
cd /Users/thisuradodangoda/Development/iOS\ Tests/ClaudeTestiOSApp/CCQuiz
git add CCQuiz/Views/QuizView.swift
git commit -m "refactor: restructure quizview layout for responsive space allocation"
```

---

## Task 4: Manual UI Testing

**Files:**
- Test: `CCQuiz/Views/QuizView.swift` (Preview)

**Steps:**

- [ ] **Step 1: Run the app preview**

Open Xcode and view the preview for QuizView (line 122-125). The preview should display the quiz interface.

- [ ] **Step 2: Test with short questions**

Using the preview or running on a simulator:
1. View a question with short text and a few answer options
2. Verify that the timer ring displays at or near its maximum height (200pt)
3. Verify the timer ring is prominent and clearly visible
4. Verify all elements fit on screen without scrolling

- [ ] **Step 3: Test with long questions and explanations**

1. Mentally simulate a long question with detailed explanation text
2. Verify that the timer ring would shrink to accommodate (you can't easily test this in preview without modifying test data, but the layout should support it)
3. Verify that the question card expands to show all content
4. Verify that the "Next Question" button remains accessible at the bottom

- [ ] **Step 4: Verify on different device sizes**

Run the app on multiple simulated devices:
- iPhone SE (small)
- iPhone 14 (standard)
- iPhone 14 Pro Max (large)

For each device, verify:
- No content is truncated
- Button is always visible and accessible
- Timer ring shrinks appropriately on smaller screens
- Layout remains readable

- [ ] **Step 5: Test landscape orientation**

On a simulator, rotate to landscape and verify:
- Layout adapts with less vertical space
- Question card still shows content fully
- Timer ring shrinks as needed
- All elements remain visible

- [ ] **Step 6: Commit final state (if manual testing passes)**

```bash
cd /Users/thisuradodangoda/Development/iOS\ Tests/ClaudeTestiOSApp/CCQuiz
git status
```

If there are any uncommitted changes from testing, review and commit them:

```bash
git add -A
git commit -m "test: verify responsive layout on multiple devices and orientations"
```

---

## Success Criteria Verification

After completing all tasks, verify:

✓ **Question card fully visible:** No text truncation in questions, options, or explanations  
✓ **Timer ring responsive:** Visible and readable on all device sizes (80-200pt range)  
✓ **Button always accessible:** "Next Question" button is visible and tappable on all devices  
✓ **No scrolling:** The entire page fits within screen bounds without any scroll views  
✓ **Dynamic adaptation:** Timer ring shrinks when long questions need space, expands when space allows  

---

## Testing Notes

- The preview in QuizView may not fully showcase the responsive behavior with long content. Full testing requires running on multiple simulated devices.
- The test data in the QuizViewModel should have questions of varying lengths to test all scenarios.
- If a particular device/orientation fails the layout test, it may indicate that device's safe area is smaller than expected and further refinement of spacing/padding may be needed.
