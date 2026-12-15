# Engineering Prompt Assistant

A plan for coordinating engineering work by voice across Codex, Claude Code, Antigravity and Grok while you stay in your current Mac window. Skydive handles visible interactions. A lead model makes routing and engineering decisions. Specialists choose how to solve the problem. You can change the goal at either level.

**Planning stage.** Start with the existing ChatGPT Mac interface and a private project note. No custom application, live connector or working voice backend is included.

## Try a handoff

1. Open a lead conversation and give it the project goal, the current revision and any fixed constraints.
2. Show an approved drawing or report. Ask Skydive “Point to the opening I mean. Draft a check for a 0.50 mm shift to the left. Keep connector J2 fixed. Show me who needs to review it.”
3. Check the destination and draft. Share the task manually or authorize the specific dispatch. Ask for a brief update when the result is ready.
4. Try a correction such as “Use 0.30 mm instead.” Check that the old result is set aside and the unaffected board review remains valid.

## Read only what you need

| Question | Guide |
|---|---|
| How do I coordinate agents and choose models within a budget? | [Skydive workflow and reusable prompts](docs/SKYDIVE.md) |
| How do I stay in CAD and see or hear progress? | [Overlay, voice and interruption plan](docs/INTERACTION.md) |
| How do we preserve model judgment and check hallucinations? | [Model autonomy, technical English and evaluation](docs/AUTONOMY.md) |
| What has actually been tested? | [Project status](STATUS.md) |

## Hand this to another agent

> Read STATUS.md and the relevant design guide. Help me run or evaluate the workflow I request. Preserve my objective and confirmed constraints. Use your judgment on methods. Separate measured outcomes from proposals. Ask before starting an unrequested build.

If you later want a software implementation, name the component and the completion criteria. The [developer handoff](AGENTS.md) and [optional editor design](docs/BUILD.md) are available without importing the entire [historical product review](docs/RESEARCH.md) into the model context.

## Earlier Swift starter

The repository also contains [PromptCore](Sources/PromptCore), a small Swift library for review responses and session identity, [editor instructions](Sources/PromptCore/Resources/Engineering-Prompt-Editor.txt) and [18 synthetic cases](Tests/PromptCoreTests/Fixtures/engineering.json). The optional library can be checked with `swift test` using a compatible Swift toolchain. Its tests do not measure model quality. No app is needed to read or try the workflow.

Keep private engineering drawings, usage details, real conversations and credentials outside this public repository.
