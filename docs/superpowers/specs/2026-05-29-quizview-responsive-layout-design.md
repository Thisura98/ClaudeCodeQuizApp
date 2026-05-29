# QuizView Responsive Layout Design

**Date:** 2026-05-29  
**Status:** Design Phase

## Problem Statement

The QuizView UI has layout issues when displaying questions with long explanations or incorrect answer feedback:
- The timer ring and question indicator get pushed out of view
- Users may be unable to access the "Next Question" button
- Content doesn't scale intelligently to keep the main question card visible

## Design Goals

1. **Question Card Priority:** Question content is always fully visible with no text truncation
2. **Proportional Scaling:** Timer ring and decorative elements (streak, counter) shrink proportionally to accommodate question content
3. **No Scrolling:** The entire page remains non-scrollable—everything fits by layout design
4. **Minimum Readability:** All elements maintain readable minimum sizes (timer text ≥ 14pt, counter visible, etc.)
5. **Fixed Button Access:** The "Next Question" button is always accessible and never pushed off-screen

## Solution: Priority-Based Constraint Layout

### Layout Hierarchy

```
ZStack (full screen)
├── Background
└── VStack (Quiz Content)
    ├── Fixed Header
    │   └── Question Counter + Score (HStack)
    ├── Flexible Top Section (HStack)
    │   ├── Streak Indicator (flexible width)
    │   └── Timer Ring (fixed 80pt × 80pt)
    ├── Question Card (expands to fill remaining space)
    ├── Spacer (minimal, flexible)
    └── Action Button (fixed height)
```

### Key Component Changes

#### Timer Ring (TimerRingView)
- **Current:** `frame(minHeight: 100, maxHeight: 300)` — flexible sizing
- **New:** `frame(width: 80, height: 80)` — fixed size
- **Rationale:** Timer ring is a secondary UI element; fixing its size frees up vertical space for the question card
- **Readability:** 80pt maintains readability of timer text (48pt bold font for seconds, "seconds" label)

#### Question Card (QuestionCardView)
- **Current:** `.fixedSize(horizontal: false, vertical: true)` — only takes space needed
- **New:** Remove `fixedSize` modifier, add `.frame(maxHeight: .infinity)` 
- **Rationale:** Allows the card to expand and fill all available vertical space while keeping content fully visible
- **Constraint:** No truncation—text is allowed to expand the card naturally

#### QuizView Layout (VStack structure)
- **Spacing:** Keep 16pt spacing between major sections for visual clarity
- **Spacer Usage:** Minimal spacers; content drives layout, not empty space
- **Button:** Always `.frame(maxHeight: 50)` with fixed height, positioned at bottom
- **Priority:** Question card gets remaining space after headers and button are allocated

### Space Allocation Algorithm

1. **Fixed Elements:** Header (≈60pt) + Button (50pt) + padding/spacing (≈40pt) = ≈150pt reserved
2. **Header Section:** Timer ring (80pt) + streak area (flexible width, minimal height)
3. **Question Card:** Gets `maxHeight: .infinity` to expand into remaining space
4. **Overflow Handling:** No scrolling; all content must fit within screen bounds by design

### Minimum Sizes & Constraints

| Element | Min Size | Max Size | Behavior |
|---------|----------|----------|----------|
| Timer Ring | 80pt × 80pt | 80pt × 80pt | Fixed, non-negotiable |
| Timer Text | 14pt | 48pt | Scales with device, minimum 14pt for readability |
| Question Counter | 12pt (caption) | 14pt | Maintains caption size, always visible |
| Question Card | Fits content | `.infinity` | Expands to fill available space |
| Button | 50pt | 50pt | Fixed height, always visible |

### Device Considerations

- **Portrait:** Standard layout as described
- **Landscape:** Same layout applies; less vertical space means header elements remain fixed while question card adapts
- **Large Devices:** Question card has more space to display long explanations
- **Small Devices:** Fixed header and button sizes remain; question card scales down appropriately

## Implementation Checklist

- [ ] Update `TimerRingView` to use fixed 80pt frame
- [ ] Update `QuestionCardView` to remove `.fixedSize(vertical: true)`
- [ ] Update `QuizView` layout to properly distribute space
- [ ] Test with various question lengths (short, medium, long with explanations)
- [ ] Test on different device sizes and orientations
- [ ] Verify button is always accessible (no off-screen positioning)
- [ ] Verify no content is truncated

## Trade-offs

| Aspect | Trade-off | Rationale |
|--------|-----------|-----------|
| Timer Ring Size | Fixed 80pt instead of flexible | Questions are the main focus; timer is secondary info |
| Header Density | Compact but readable | Maximizes space for question content |
| No Scrolling | Requires careful frame management | Keeps quiz focused and prevents distraction |

## Success Criteria

✓ Question card fully visible on all tested devices  
✓ No text truncation in questions or explanations  
✓ Timer ring and counter remain readable  
✓ "Next Question" button always accessible without off-screen scrolling  
✓ Layout adapts smoothly to different question content lengths  
