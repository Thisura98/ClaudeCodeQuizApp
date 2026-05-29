# Branch Abandoned: I had things to learn about how CC works

# CCQuiz

A SwiftUI-based iOS quiz application designed to test knowledge about Claude Code features, commands, and concepts. CCQuiz provides an engaging, interactive way to learn about the Claude Code development environment.

## Overview

CCQuiz is a comprehensive quiz app covering key topics related to Claude Code:

- **Commands**: /clear, /compact, /config, /review, /verify, /help
- **Hooks**: Event-driven shell commands in settings.json
- **MCP (Model Context Protocol)**: Integration with external tools and services
- **Agents**: Specialized sub-agents for complex tasks (Explore, Plan, etc.)
- **Settings & Configuration**: CLAUDE.md, project settings, memory system
- **Core Concepts**: Fast mode, prompt caching, memory persistence, /loop skill

## Features

### Quiz Gameplay
- **Timed Questions**: Each question has a 30-second timer (customizable)
- **Multiple Choice**: Four options per question
- **Immediate Feedback**: Detailed explanations after each answer
- **Progress Tracking**: Monitor your quiz performance across sessions
- **Category Filtering**: Questions organized by topic

### User Experience
- **Dark Theme**: Modern, comfortable dark mode interface
- **Progress Visualization**: Visual feedback on quiz performance
- **Timer Ring View**: Animated countdown timer
- **Results Summary**: Comprehensive results view with scoring

### Settings
- **Customizable Quiz Parameters**: Adjust time per question and other settings
- **Progress History**: Track performance over time

## Architecture

### Models
- `Question`: Represents a quiz question with multiple choice options, correct answer, and explanation
- `QuizSession`: Manages the state of a quiz in progress
- `GameProgress`: Tracks user performance and history

### ViewModels
- `QuizViewModel`: Handles quiz logic, timer management, and answer submission
- `ProgressViewModel`: Manages overall progress tracking and statistics

### Views
- `HomeView`: Entry point and main navigation
- `QuizView`: Main quiz interface with question display
- `QuestionCardView`: Individual question presentation
- `ResultsView`: Quiz results and scoring
- `ProgressView`: Statistics and progress tracking
- `SettingsView`: User preferences
- `TimerRingView`: Visual countdown timer

### Styling
- `Theme.swift`: Centralized color and styling system
- `Color+Extensions.swift`: Custom color utilities

## Getting Started

### Requirements
- Xcode 15.0+
- iOS 15.0+
- Swift 5.9+

### Installation
1. Open `CCQuiz.xcodeproj` in Xcode
2. Select the appropriate target and simulator/device
3. Build and run with `Cmd + R`

## Project Structure

```
CCQuiz/
├── CCQuizApp.swift           # App entry point
├── ContentView.swift          # Root view (if used)
├── Models/
│   ├── Question.swift         # Question model & question bank
│   ├── QuizSession.swift      # Quiz session management
│   └── GameProgress.swift     # Progress tracking
├── ViewModels/
│   ├── QuizViewModel.swift    # Quiz logic
│   └── ProgressViewModel.swift # Progress management
├── Views/
│   ├── HomeView.swift         # Main screen
│   ├── QuizView.swift         # Quiz interface
│   ├── QuestionCardView.swift # Question display
│   ├── ResultsView.swift      # Results screen
│   ├── ProgressView.swift     # Statistics screen
│   ├── SettingsView.swift     # Settings screen
│   ├── TimerRingView.swift    # Timer visualization
│   ├── Theme.swift            # Styling system
│   └── Color+Extensions.swift # Color utilities
├── Assets.xcassets/           # Images and app icon
└── Info.plist                 # App configuration
```

## Question Bank

The app includes 35+ questions across 6 categories:

1. **Commands** (6 questions): Core Claude Code commands
2. **Hooks** (5 questions): Event-driven automation
3. **MCP** (6 questions): Model Context Protocol integration
4. **Agents** (5 questions): Sub-agent capabilities
5. **Settings** (6 questions): Configuration and preferences
6. **Concepts** (6 questions): Core Claude Code concepts

Each question includes multiple choice options, a correct answer indicator, and a detailed explanation.

## Building for Distribution

1. Select "Any iOS Device" as the build destination
2. Product → Archive
3. Distribute through App Store Connect or TestFlight

## License

This project is provided as-is for testing and educational purposes.

## Author

Created by Thisura Dodangoda
