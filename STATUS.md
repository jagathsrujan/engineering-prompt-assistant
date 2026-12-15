# Project status

**Next action** — Run `swift test` and `./scripts/package-mac.sh`. Read [the Skydive workflow](docs/SKYDIVE.md). Add a user-triggered rewrite provider behind a protocol and retain the current manual/Skydive review path. Feed real responses through PromptCore.Review with supplied evidence IDs. Keep the original editable, allow cancellation and prevent stale responses from replacing newer text. Test the independent Skydive workflow when available.

## Progress

- [x] Assemble the product brief, research, runtime prompt and 18 synthetic cases.
- [x] Create Swift package with response validation, insertion boundaries and pinned session resolution.
- [x] Native review window, optional Skydive instructions, local warning examples, copy controls and ad-hoc app packaging.
- [ ] Live Skydive trial with synthetic data. No SDK integration assumed.
- [ ] Independent model provider, menu bar access, keyboard shortcut and optional guarded selection handling.
- [ ] Project memory, engineering checks, correction flow and reference review.
- [ ] Codex Desktop, Claude Code Desktop and Antigravity Desktop activity adapters.
- [ ] Mechanical, aerospace and electronics context readers and proactive advice.
- [ ] Semantic evaluation, per-app smoke tests, packaging and user guide.

## Verification log

The app does not generate prompts by itself yet. Desktop agent integration and model quality have not been evaluated. Keep each future entry short. Include tested commands, outcome, environment and any remaining blocker.

- 2026-12-14 · Apple Silicon Mac, Swift 6.4.2 · `swift test` passed 6 XCTest tests with 0 failures. `swift build -c release` passed for the PromptCore library.

- 2026-12-15 · Apple Silicon Mac, Swift 6.4.2 · 11 XCTest tests passed. The release app built, passed local signature and resource checks, and rendered the synthetic example. Live Skydive interaction and host-app workflows remain unverified.
