# QuizView Dynamic Layout Design

**Date:** 2026-05-29  
**Problem:** Questions and answers that expand beyond one line push other UI elements (timer ring, question indicator, next button) out of view or off-screen.  
**Solution:** Implement proportional scaling on the timer ring using aspect ratio constraints while maintaining flexible question card expansion.

## Overview

The QuizView currently uses a VStack layout with conflicting size constraints that prevent proper dynamic adjustment when question/answer text expands. The QuestionCardView's `fixedSize` modifier forces it to shrink to its content, while a competing `frame(maxHeight: .infinity)` creates layout conflict. The timer ring has a fixed height frame that doesn't scale, causing the overall layout to break.

The solution uses aspect ratio constraints on the timer ring so it shrinks proportionally as the question card expands, while removing the conflicting size modifiers. This allows all elements to coexist dynamically without needing ScrollView complexity.

## Layout Hierarchy

```
ZStack
  └─ VStack (spacing: 16)
     ├─ Header HStack (Question X/20 + Score)          [fixed height]
     ├─ Streak + Timer HStack (spacing: 16)            [proportional height]
     │  ├─ Streak VStack                                [fixed width]
     │  └─ TimerRingView                                [aspect ratio 1:1, shrinks with space]
     ├─ QuestionCardView                                [expands to fill available space]
     ├─ Spacer()
     ├─ Next Button or "Choose an answer" prompt       [fixed height]
     └─ Bottom Spacer (height: 8)                       [fixed height]
```

## Key Changes

### 1. Remove `fixedSize` from QuestionCardView
**File:** `Views/QuestionCardView.swift` (line 56)

**Current:**
```swift
.fixedSize(horizontal: false, vertical: true)
```

**Change to:** Remove this line entirely.

**Reason:** `fixedSize` forces the card to shrink to content size, conflicting with the VStack's need to distribute space. Removing it allows proper flex behavior while `layoutPriority(1)` still ensures the question gets priority in space allocation.

### 2. Simplify QuestionCardView Frame in QuizView
**File:** `Views/QuizView.swift` (lines 63-72)

**Current:**
```swift
QuestionCardView(...)
    .layoutPriority(1)
    .frame(maxHeight: .infinity)
```

**Change to:**
```swift
QuestionCardView(...)
    .layoutPriority(1)
```

**Reason:** Without `fixedSize`, the `frame(maxHeight: .infinity)` becomes redundant. The VStack will naturally give the question card priority due to `layoutPriority(1)`.

### 3. Add Aspect Ratio Constraint to TimerRingView
**File:** `Views/QuizView.swift` (lines 55-61)

**Current:**
```swift
TimerRingView(
    timeRemaining: viewModel.timeRemaining,
    totalTime: viewModel.session.timePerQuestion
)
.frame(minHeight: 100, maxHeight: 300)
```

**Change to:**
```swift
TimerRingView(
    timeRemaining: viewModel.timeRemaining,
    totalTime: viewModel.session.timePerQuestion
)
.frame(maxHeight: 300)
.aspectRatio(1, contentMode: .fit)
```

**Reason:** The aspect ratio constraint forces the timer ring to maintain a square shape while shrinking proportionally with available space. Removing `minHeight: 100` allows it to compress smoothly as the question card expands. The `maxHeight: 300` provides an upper bound for normal layouts.

### 4. No Changes to QuestionCardView Structure
The QuestionCardView component itself (`Views/QuestionCardView.swift`) requires no changes. Its internal VStack layout and content handling remain as-is.

## Behavior

**Normal state (short questions):**
- Timer ring displays at full size (up to 300pt height)
- All elements visible without scrolling
- Proportional spacing maintained

**Expanded state (long questions/answers):**
- Question card expands to fill available vertical space
- Timer ring shrinks proportionally to maintain aspect ratio (1:1)
- Timer ring remains visible (doesn't scroll away)
- No scrolling needed unless content is extremely large
- Next button remains anchored at bottom

**Very large content:**
- If question card content cannot fit even with timer ring fully compressed, the layout may require scrolling (handled by system behavior)
- All elements remain accessible

## Testing Strategy

Since the user prefers to avoid UI testing, this design was validated through:
- Code structure analysis
- SwiftUI layout constraint reasoning
- Comparison with existing working layouts in the codebase

The implementation should be tested by:
- Visual inspection with multi-line questions/answers in the running app
- Verification on different device sizes (iPhone SE, iPhone 15 Pro, etc.)
- Testing both short and long question/answer combinations

## Dependencies

- No new dependencies required
- No changes to models, view models, or data structures
- Pure view layer modifications

## Rollback Plan

If the aspect ratio approach creates unintended side effects:
1. Revert the three frame/modifier changes in QuizView.swift
2. The original behavior is restored (minus the layout bugs)
