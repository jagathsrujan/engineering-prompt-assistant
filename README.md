# Engineering Prompt Assistant

**Prompt Bench** is a macOS prototype for reviewing engineering prompts before they reach Codex, Claude Code or Antigravity. Keep your existing dictation or ask Skydive to read an approved reference and write a proposal in this window. Compare it with your original, resolve any open question and copy just the reviewed text.

![Prompt Bench showing a synthetic enclosure clearance request and revision discrepancy](docs/preview.png)

## Try the prototype

On a Mac with Xcode and Swift 5.9 or newer, run the following commands.

```sh
git clone https://github.com/jagathsrujan/engineering-prompt-assistant.git
cd engineering-prompt-assistant
swift test
./scripts/package-mac.sh
open ".build/local/Prompt Bench.app"
```

The script makes an ad-hoc signed local build. Choose **Try example** or **Skydive setup**. The [Skydive guide](docs/SKYDIVE.md) includes spoken examples, permission boundaries and fallback steps. Skydive operates the visible UI independently. It requires eligible ChatGPT access. You can always type or paste manually.

**What works today** · A native review window, setup instructions, limited local checks for measurements and wording, question handling and reviewed copying. No built-in inference, chat binding, live CAD access or background monitoring yet. The target selector is a label. See [progress](STATUS.md).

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

## Repository map

The test suite checks local behavior and fixture structure. Model accuracy and live Skydive operation need separate testing.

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
