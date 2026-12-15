# Engineering Prompt Assistant

A macOS companion for turning rough dictation into precise prompts for mechanical, aerospace and electronics work. Keep using the speech input in **Codex Desktop, Claude Code in Claude Desktop, or Google Antigravity Desktop**. Select an unsent draft, review the proposed wording and insert it yourself.

**Current state** · This repository contains a tested Swift core, product specification, research and evaluation cases. The menu bar application, model providers, desktop integrations and engineering context readers are still to be built. See [progress](STATUS.md).

## Try the workflow without building an app

Read the [Skydive multi-agent workflow](docs/SKYDIVE.md). It includes reusable instructions, a five-line handoff, a worked example across three desktop agents, and criteria for deciding what to automate later.

## Start the build with any coding agent

Clone this repository or download its ZIP and open the extracted folder in an agent with file and terminal access. Use a Mac with Xcode for the desktop build. Paste this instruction into the agent.

> Read AGENTS.md and STATUS.md. Implement the complete macOS Engineering Prompt Assistant in this repository. Start at the first unfinished task and continue through all milestones, tests and app packaging. Make actual code changes. Keep STATUS.md current so another agent can resume. Report the build location, checks run and any remaining blockers.

No earlier conversation is needed. For agents with limited context, the [build specification](docs/BUILD.md) is the primary product reference. The [research and code review](docs/RESEARCH.md) is optional background.

## Example

The selected part is the enclosure lid in revision C.

**Dictation**
“Take two millimeters off this, sorry one millimeter off the height, just see if the board still fits. Don't touch the file.”

**Proposed prompt**
“Check whether reducing the revision C enclosure lid height by 1 mm would still allow the existing board to fit. Report clearance issues without modifying the file.”

If the units or target are unclear, the editor asks a short question. If another agent used a different board revision, the editor shows that discrepancy separately. It never sends the message.

## Run the starter

Use Swift 5.9 or newer with Swift Package Manager. The current library and tests have no external package dependencies and require no model credentials.

```sh
git clone https://github.com/jagathsrujan/engineering-prompt-assistant.git
cd engineering-prompt-assistant
swift test
swift build -c release
```

The release command currently builds a library. The first app milestone adds a launchable desktop target. The existing tests check response validation, insertion boundaries, session matching and resource integrity. They do not measure model accuracy.

| File | Purpose |
|---|---|
| [AGENTS.md](AGENTS.md) | Task order, engineering constraints and completion criteria |
| [STATUS.md](STATUS.md) | Resume point and verification record |
| [docs/BUILD.md](docs/BUILD.md) | Desktop workflow, agent adapters, engineering context and acceptance criteria |
| [docs/RESEARCH.md](docs/RESEARCH.md) | Product comparisons, source links and reproducible failure cases |
| [Editor instructions](Sources/PromptCore/Resources/Engineering-Prompt-Editor.txt) | Runtime instructions for the rewriting model |
| [Evaluation cases](Tests/PromptCoreTests/Fixtures/engineering.json) | 18 synthetic prompts and expected behaviors |
| [PromptCore](Sources/PromptCore) | Swift response validation and session matching |

This is a public repository. Keep private engineering drawings, real conversations, API keys and user data outside the checkout. Use synthetic inputs for shared tests.
