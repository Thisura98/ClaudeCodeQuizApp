# QuizView Dynamic Layout Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Fix the QuizView layout so that questions and answers expanding beyond one line don't push other UI elements off-screen. The timer ring, streak indicator, and next button should remain visible with the timer ring shrinking proportionally.

**Architecture:** Remove conflicting size constraints from QuestionCardView and add aspect ratio constraint to TimerRingView. This allows the question card to expand naturally while the timer ring compresses proportionally to maintain its square aspect ratio.

**Tech Stack:** SwiftUI, Swift 5.9+

---

### Task 1: Remove fixedSize from QuestionCardView

**Files:**
- Modify: `CCQuiz/Views/QuestionCardView.swift:56`

- [ ] **Step 1: Open QuestionCardView.swift and locate the fixedSize modifier**

The file is at `/Users/thisuradodangoda/Development/iOS Tests/ClaudeTestiOSApp/CCQuiz/CCQuiz/Views/QuestionCardView.swift`. Find line 56 which contains `.fixedSize(horizontal: false, vertical: true)`.

- [ ] **Step 2: Remove the fixedSize line**

Replace this:
```swift
        .padding(16)
        .background(AppTheme.surface)
        .cornerRadius(12)
        .fixedSize(horizontal: false, vertical: true)
    }
```

With this:
```swift
        .padding(16)
        .background(AppTheme.surface)
        .cornerRadius(12)
    }
```

**Reason:** The `fixedSize` modifier forces the card to shrink to its content size, preventing the VStack parent from distributing space. Removing it allows proper layout behavior while `layoutPriority(1)` in QuizView maintains priority.

- [ ] **Step 3: Verify syntax by checking the file compiles**

Run: `cd /Users/thisuradodangoda/Development/iOS\ Tests/ClaudeTestiOSApp/CCQuiz && xcodebuild build -scheme CCQuiz -configuration Debug 2>&1 | head -50`

Expected: No compilation errors related to QuestionCardView.swift.

- [ ] **Step 4: Commit the change**

```bash
cd /Users/thisuradodangoda/Development/iOS\ Tests/ClaudeTestiOSApp/CCQuiz
git add CCQuiz/Views/QuestionCardView.swift
git commit -m "fix: remove fixedSize constraint from QuestionCardView for dynamic layout"
```

---

### Task 2: Update TimerRingView frame constraints in QuizView

**Files:**
- Modify: `CCQuiz/Views/QuizView.swift:55-61`

- [ ] **Step 1: Open QuizView.swift and locate the TimerRingView**

The file is at `/Users/thisuradodangoda/Development/iOS Tests/ClaudeTestiOSApp/CCQuiz/CCQuiz/Views/QuizView.swift`. Find lines 55-61 where TimerRingView is instantiated.

- [ ] **Step 2: Replace the frame modifier with aspect ratio constraint**

Replace this:
```swift
                    TimerRingView(
                        timeRemaining: viewModel.timeRemaining,
                        totalTime: viewModel.session.timePerQuestion
                    )
                    .frame(minHeight: 100, maxHeight: 300)
//                        .frame(minWidth: 100, maxWidth: 300)
```

With this:
```swift
                    TimerRingView(
                        timeRemaining: viewModel.timeRemaining,
                        totalTime: viewModel.session.timePerQuestion
                    )
                    .frame(maxHeight: 300)
                    .aspectRatio(1, contentMode: .fit)
```

**Reason:** The aspect ratio constraint maintains a square shape while allowing proportional shrinking. Removing `minHeight: 100` allows the timer to compress smoothly as the question card expands. The `maxHeight: 300` provides an upper bound for normal layouts.

- [ ] **Step 3: Verify syntax by checking the file compiles**

Run: `cd /Users/thisuradodangoda/Development/iOS\ Tests/ClaudeTestiOSApp/CCQuiz && xcodebuild build -scheme CCQuiz -configuration Debug 2>&1 | head -50`

Expected: No compilation errors related to QuizView.swift.

- [ ] **Step 4: Commit the change**

```bash
cd /Users/thisuradodangoda/Development/iOS\ Tests/ClaudeTestiOSApp/CCQuiz
git add CCQuiz/Views/QuizView.swift
git commit -m "fix: add aspectRatio constraint to TimerRingView for proportional scaling"
```

---

### Task 3: Remove frame(maxHeight: .infinity) from QuestionCardView in QuizView

**Files:**
- Modify: `CCQuiz/Views/QuizView.swift:71-72`

- [ ] **Step 1: Open QuizView.swift and locate the QuestionCardView modifiers**

Find lines 71-72 where QuestionCardView has `.layoutPriority(1)` and `.frame(maxHeight: .infinity)`.

- [ ] **Step 2: Remove the frame modifier**

Replace this:
```swift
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
```

With this:
```swift
                    QuestionCardView(
                        question: viewModel.session.currentQuestion,
                        isAnswered: viewModel.isAnswered,
                        selectedIndex: viewModel.selectedIndex,
                        onSelectAnswer: { index in
                            viewModel.submitAnswer(index)
                        }
                    )
                    .layoutPriority(1)
```

**Reason:** Without the `fixedSize` constraint in QuestionCardView, the `frame(maxHeight: .infinity)` becomes redundant. The VStack will naturally give the question card priority for space allocation due to `layoutPriority(1)`.

- [ ] **Step 3: Verify syntax by checking the file compiles**

Run: `cd /Users/thisuradodangoda/Development/iOS\ Tests/ClaudeTestiOSApp/CCQuiz && xcodebuild build -scheme CCQuiz -configuration Debug 2>&1 | head -50`

Expected: No compilation errors related to QuizView.swift.

- [ ] **Step 4: Commit the change**

```bash
cd /Users/thisuradodangoda/Development/iOS\ Tests/ClaudeTestiOSApp/CCQuiz
git add CCQuiz/Views/QuizView.swift
git commit -m "fix: remove redundant frame constraint from QuestionCardView for cleaner layout"
```

---

### Task 4: Verify all changes and test layout behavior

**Files:**
- Test: None (user prefers to avoid UI testing)
- Verify: QuizView.swift, QuestionCardView.swift

- [ ] **Step 1: Run a full build to ensure all changes compile together**

```bash
cd /Users/thisuradodangoda/Development/iOS\ Tests/ClaudeTestiOSApp/CCQuiz
xcodebuild build -scheme CCQuiz -configuration Debug
```

Expected: Build succeeds with no errors or warnings related to the modified view files.

- [ ] **Step 2: Review the git log to confirm all three changes are committed**

```bash
cd /Users/thisuradodangoda/Development/iOS\ Tests/ClaudeTestiOSApp/CCQuiz
git log --oneline -5
```

Expected: Three commits related to the layout fixes appear in recent history.

- [ ] **Step 3: View the final state of QuizView.swift to confirm changes**

Visually inspect QuizView.swift around lines 55-72 to confirm:
- TimerRingView has `.frame(maxHeight: 300)` and `.aspectRatio(1, contentMode: .fit)`
- QuestionCardView no longer has `.frame(maxHeight: .infinity)`
- QuestionCardView still has `.layoutPriority(1)`

- [ ] **Step 4: View the final state of QuestionCardView.swift to confirm changes**

Visually inspect QuestionCardView.swift around line 56 to confirm:
- The closing brace `}` appears immediately after `.cornerRadius(12)` with no `.fixedSize` modifier

---

## Plan Self-Review

**Spec Coverage:** ✓ All three key changes from the spec are implemented
- Remove fixedSize from QuestionCardView (Task 1)
- Add aspectRatio to TimerRingView (Task 2)
- Remove frame(maxHeight: .infinity) from QuestionCardView in QuizView (Task 3)

**Placeholder Scan:** ✓ No TBD, TODO, or vague instructions. All steps contain exact code and commands.

**Type Consistency:** ✓ All Swift syntax is consistent and follows the existing codebase patterns.

**Compilation Verification:** ✓ Each task includes a build step to verify syntax correctness.
