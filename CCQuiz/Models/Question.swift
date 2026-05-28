import Foundation

struct Question: Identifiable, Codable {
    let id: UUID
    let text: String
    let options: [String]
    let correctIndex: Int
    let explanation: String
    let category: Category

    enum Category: String, Codable, CaseIterable {
        case commands
        case hooks
        case mcp
        case agents
        case settings
        case concepts
    }
}

let questionBank: [Question] = [
    Question(
        id: UUID(),
        text: "Which command clears the entire conversation history?",
        options: ["clear", "reset", "forget", "wipe"],
        correctIndex: 0,
        explanation: "/clear removes all messages from the current conversation, giving you a fresh start.",
        category: .commands
    ),
    Question(
        id: UUID(),
        text: "What does the /compact command do?",
        options: [
            "Compresses all messages into a single file",
            "Summarizes conversation to free context window",
            "Compiles your project",
            "Combines multiple files into one"
        ],
        correctIndex: 1,
        explanation: "/compact summarizes the conversation history to help free up context window space while preserving key information.",
        category: .commands
    ),
    Question(
        id: UUID(),
        text: "How do you open settings in Claude Code?",
        options: ["/settings", "/config", "/preferences", "/options"],
        correctIndex: 1,
        explanation: "/config opens the configuration interface for Claude Code settings.",
        category: .commands
    ),
    Question(
        id: UUID(),
        text: "What does the /review skill do?",
        options: [
            "Reads code reviews from GitHub",
            "Runs a code review on the current diff",
            "Reviews your chat history",
            "Checks for outdated dependencies"
        ],
        correctIndex: 1,
        explanation: "/review (and the code-review skill) analyzes your current diff for bugs and optimization opportunities.",
        category: .commands
    ),
    Question(
        id: UUID(),
        text: "Which skill helps you verify a code change actually works?",
        options: ["/test", "/verify", "/check", "/validate"],
        correctIndex: 1,
        explanation: "The /verify skill runs your app and observes behavior to confirm a change works as intended.",
        category: .commands
    ),
    Question(
        id: UUID(),
        text: "What does /help show?",
        options: [
            "Help for your current project",
            "Available commands and usage info",
            "Common error messages",
            "Tutorial videos"
        ],
        correctIndex: 1,
        explanation: "/help displays all available commands and their usage information.",
        category: .commands
    ),
    Question(
        id: UUID(),
        text: "What are hooks in Claude Code?",
        options: [
            "Fishing-related easter eggs",
            "Shell commands that execute in response to events",
            "Keyboard shortcuts",
            "Git commit hooks only"
        ],
        correctIndex: 1,
        explanation: "Hooks are shell commands configured to run automatically in response to Claude Code events.",
        category: .hooks
    ),
    Question(
        id: UUID(),
        text: "Where are hooks configured?",
        options: [
            ".github/workflows",
            "CLAUDE.md",
            "settings.json",
            ".git/hooks"
        ],
        correctIndex: 2,
        explanation: "Hooks are configured in settings.json in the .claude directory or project root.",
        category: .hooks
    ),
    Question(
        id: UUID(),
        text: "Which hook fires before a tool executes?",
        options: [
            "PostToolUse",
            "ToolStart",
            "PreToolUse",
            "ToolValidate"
        ],
        correctIndex: 2,
        explanation: "The PreToolUse hook fires before a tool call executes, allowing you to block or modify behavior.",
        category: .hooks
    ),
    Question(
        id: UUID(),
        text: "What file contains project-level settings and hooks?",
        options: [
            "project.json",
            ".claude/settings.json",
            "claude.config",
            ".clauderc"
        ],
        correctIndex: 1,
        explanation: ".claude/settings.json contains project-specific configuration including hooks and permissions.",
        category: .hooks
    ),
    Question(
        id: UUID(),
        text: "Can hooks block tool execution?",
        options: [
            "No, hooks only log events",
            "Yes, a non-zero exit code blocks execution",
            "Only for read operations",
            "Only with admin permissions"
        ],
        correctIndex: 1,
        explanation: "Hooks can block tool execution by exiting with a non-zero status code.",
        category: .hooks
    ),
    Question(
        id: UUID(),
        text: "What does MCP stand for?",
        options: [
            "Model Code Protocol",
            "Model Context Protocol",
            "Machine Communication Protocol",
            "Multi-Client Platform"
        ],
        correctIndex: 1,
        explanation: "MCP stands for Model Context Protocol, a standard for connecting models to external tools.",
        category: .mcp
    ),
    Question(
        id: UUID(),
        text: "What does MCP enable Claude Code to do?",
        options: [
            "Write faster code",
            "Connect to external tools and services",
            "Use multiple AI models",
            "Store user credentials securely"
        ],
        correctIndex: 1,
        explanation: "MCP enables Claude Code to integrate with external tools, databases, and services seamlessly.",
        category: .mcp
    ),
    Question(
        id: UUID(),
        text: "Where are MCP servers configured?",
        options: [
            "CLAUDE.md only",
            ".claude/settings.json under mcpServers",
            "global settings only",
            "Environment variables only"
        ],
        correctIndex: 1,
        explanation: "MCP servers are configured in .claude/settings.json under the mcpServers section.",
        category: .mcp
    ),
    Question(
        id: UUID(),
        text: "What transport types does MCP support?",
        options: [
            "HTTP only",
            "WebSocket only",
            "stdio and SSE",
            "gRPC and REST"
        ],
        correctIndex: 2,
        explanation: "MCP supports stdio (local processes) and SSE (Server-Sent Events) for remote connections.",
        category: .mcp
    ),
    Question(
        id: UUID(),
        text: "What is a MCP resource?",
        options: [
            "A tool that writes files",
            "Read-only data exposed to the model",
            "A payment plan",
            "A backup service"
        ],
        correctIndex: 1,
        explanation: "A MCP resource is read-only data that servers expose to Claude for context without modification.",
        category: .mcp
    ),
    Question(
        id: UUID(),
        text: "What is the Agent tool used for?",
        options: [
            "Managing npm packages",
            "Launching specialized sub-agents for complex tasks",
            "Running background processes",
            "Version control operations"
        ],
        correctIndex: 1,
        explanation: "The Agent tool launches specialized sub-agents (Explore, Plan, etc.) to handle complex tasks independently.",
        category: .agents
    ),
    Question(
        id: UUID(),
        text: "What subagent type is for read-only codebase search?",
        options: ["Search", "Explore", "Query", "Scan"],
        correctIndex: 1,
        explanation: "The Explore subagent specializes in fast, read-only codebase searching and pattern finding.",
        category: .agents
    ),
    Question(
        id: UUID(),
        text: "What does isolation: \"worktree\" do for an agent?",
        options: [
            "Prevents network access",
            "Gives it an isolated git worktree copy",
            "Runs it in a container",
            "Disables file writing"
        ],
        correctIndex: 1,
        explanation: "isolation: \"worktree\" creates an isolated git worktree so the agent has a sandbox environment.",
        category: .agents
    ),
    Question(
        id: UUID(),
        text: "What is run_in_background for agents?",
        options: [
            "Runs at 3 AM",
            "Runs the agent without blocking the main thread",
            "Hides the agent output",
            "Runs only in dark mode"
        ],
        correctIndex: 1,
        explanation: "run_in_background lets agents work asynchronously so you're not blocked waiting for results.",
        category: .agents
    ),
    Question(
        id: UUID(),
        text: "What file provides persistent instructions to all agents?",
        options: [
            "README.md",
            "CLAUDE.md",
            "instructions.json",
            ".agentrc"
        ],
        correctIndex: 1,
        explanation: "CLAUDE.md provides persistent, project-level instructions visible to all agents and Claude.",
        category: .agents
    ),
    Question(
        id: UUID(),
        text: "What is the purpose of CLAUDE.md?",
        options: [
            "Markdown tutorial file",
            "Provides persistent project-level instructions to Claude",
            "Configuration file for dependencies",
            "Changelog documentation"
        ],
        correctIndex: 1,
        explanation: "CLAUDE.md is a project file that provides context and instructions for Claude to follow throughout.",
        category: .settings
    ),
    Question(
        id: UUID(),
        text: "Which settings file takes precedence?",
        options: [
            "Global always wins",
            "Project always wins",
            "Last modified file",
            "Environment variables always"
        ],
        correctIndex: 1,
        explanation: "Project .claude/settings.json takes precedence over global settings.",
        category: .settings
    ),
    Question(
        id: UUID(),
        text: "What is the memory system used for?",
        options: [
            "Caching API responses",
            "Persisting context across conversations",
            "Managing RAM usage",
            "Storing API keys"
        ],
        correctIndex: 1,
        explanation: "The memory system persists context, preferences, and learning across conversation sessions.",
        category: .settings
    ),
    Question(
        id: UUID(),
        text: "How many questions can AskUserQuestion support at once?",
        options: ["1", "2", "1-4", "Unlimited"],
        correctIndex: 2,
        explanation: "AskUserQuestion supports 1 to 4 questions per call.",
        category: .settings
    ),
    Question(
        id: UUID(),
        text: "What does code-review --fix do?",
        options: [
            "Just shows findings",
            "Applies review findings directly to working tree",
            "Creates a new branch",
            "Resets all changes"
        ],
        correctIndex: 1,
        explanation: "code-review --fix applies code review findings directly to your working tree automatically.",
        category: .settings
    ),
    Question(
        id: UUID(),
        text: "What model powers Fast mode?",
        options: [
            "Claude 3 Haiku",
            "Claude Opus (faster output)",
            "Claude 3 Sonnet",
            "A lightweight custom model"
        ],
        correctIndex: 1,
        explanation: "Fast mode uses Claude Opus with faster output, not a smaller model.",
        category: .concepts
    ),
    Question(
        id: UUID(),
        text: "What is prompt caching used for?",
        options: [
            "Storing browser cache",
            "Reducing latency and cost for repeated context",
            "Improving code accuracy",
            "Organizing files"
        ],
        correctIndex: 1,
        explanation: "Prompt caching reduces latency and API costs when using repeated context across requests.",
        category: .concepts
    ),
    Question(
        id: UUID(),
        text: "Which Claude model family is most recent as of early 2025?",
        options: [
            "Claude 3.x",
            "Claude 4.x",
            "Claude 5.x",
            "Claude Pro"
        ],
        correctIndex: 1,
        explanation: "Claude 4.x is the most recent model family as of early 2025.",
        category: .concepts
    ),
    Question(
        id: UUID(),
        text: "What does the /loop skill do?",
        options: [
            "Loops through files",
            "Runs a prompt on a recurring interval",
            "Creates infinite loops for testing",
            "Polls GitHub for updates"
        ],
        correctIndex: 1,
        explanation: "/loop runs a prompt or slash command repeatedly on a specified or self-paced interval.",
        category: .concepts
    ),
    Question(
        id: UUID(),
        text: "What does the Editor Memory system store?",
        options: [
            "Only recent changes",
            "User preferences, project context, and learnings across sessions",
            "Git history only",
            "Keyboard shortcuts"
        ],
        correctIndex: 1,
        explanation: "The Memory system stores user preferences, project context, and learnings that persist across conversations.",
        category: .concepts
    )
]
