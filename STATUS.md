# Project status

**Current direction** — Evaluate the [Skydive multi-agent workflow](docs/SKYDIVE.md) using existing apps first. No app implementation is requested during this planning stage.

**If explicitly asked to build later** — Run `swift test`, then add the macOS executable target, menu bar entry and floating panel. Wire manual text input through the bundled instructions and a labelled fixture provider into PromptCore.Review. Continue with a real model provider and guarded insertion.

## Progress

- [x] Assemble the product brief, research, runtime prompt and 18 synthetic cases.
- [x] Create Swift package with response validation, insertion boundaries and pinned session resolution.
- [ ] Desktop panel, keyboard shortcut, selection handling and real inference.
- [ ] Project memory, engineering checks, correction flow and reference review.
- [ ] Codex Desktop, Claude Code Desktop and Antigravity Desktop activity adapters.
- [ ] Mechanical, aerospace and electronics context readers and proactive advice.
- [ ] Semantic evaluation, per-app smoke tests, packaging and user guide.

## Verification log

The starter is a library. Desktop integration and model quality have not been evaluated. Keep each future entry short. Include tested commands, outcome, environment and any remaining blocker.

- 2026-12-14 · Apple Silicon Mac, Swift 6.4.2 · `swift test` passed 6 XCTest tests with 0 failures. `swift build -c release` passed for the PromptCore library.
