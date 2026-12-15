# Engineering Prompt Assistant

Turn a rough spoken request into a precise engineering prompt while you stay in your CAD or PCB editor. Review the wording yourself, or ask a lead model to coordinate specialists and bring back the evidence.

**Design stage.** Relay is the working name for the floating controls in these AI-generated macOS mockups. This repo contains a workflow you can try manually and a small Swift library. The overlay, voice backend and automatic connections between apps are proposals.

[Try an example](#try-an-example) · [Explore the mockups](#what-you-see-while-you-work) · [Start as a developer or agent](#start-as-a-developer-or-agent) · [Project status](STATUS.md)

[![Relay over three tiled Mac windows. Codex waits for results, Claude Code has checked connector J2 and Antigravity is checking clearance. The engineer can hold new work or talk to the lead.](docs/mockups/agent-workspace.png)](docs/mockups/agent-workspace.png)

*One fit review across three windows.* In this example Codex leads, Claude Code checks how much space the connector occupies, and Antigravity checks the enclosure opening. You can interrupt the lead without losing the progress of either check.

## Try an example

Imagine you are looking at the front of enclosure E7. Your project note says board revision C is current. The drawing shows an opening around connector J2.

**You say**

> Can we move this left a bit? The cutout. Leave J2 where it is. Half a millimeter. Just check.

**You review this draft**

> Check whether moving the E7 enclosure opening 0.50 mm left in front view preserves clearance to fixed connector J2 on board C. Leave the design unchanged. Show the evidence for your conclusion or identify any missing measurements.

The drawing and project note supply the part, view and revision. If “this” could mean two features, point to the likely one and ask. **For prompt cleanup alone, stop at the draft.**

For a coordinated review, try the following with a synthetic project and existing desktop windows. No installation is required.

1. **Confirm the target.** Ask Skydive to identify the opening in the visible drawing and show the draft. You can also type the request directly into a lead conversation.
2. **Review the assignments.** The lead keeps the project context and chooses which checks need another model. Inspect the recipient, model, effort and prompt. Copy approved tasks manually or authorize a specific handoff where supported.
3. **Change your mind.** Say “Actually, use 0.30 mm left.” Keep the board dimensions if they still apply. Repeat only the clearance comparison that depended on 0.50 mm.
4. **Check the answer.** The lead should show which revision and measurements support the result. Until the new comparison comes back, the answer for 0.30 mm is pending.

The [Skydive workflow](docs/SKYDIVE.md) includes short prompts for each role and a guide to choosing models by available tools, reasoning needs and budget. Codex, Claude Code, Antigravity and Grok can take different roles. Each specialist chooses its own method.

## What you see while you work

These four independent examples show when the overlay should speak up and when it should stay small. Select any image to open the full-size PNG.

| Capture speech in Shapr3D | Clarify a selection in FreeCAD |
| --- | --- |
| [![A listening panel transcribes a proposed radius change while the R5 face stays visible.](docs/mockups/shapr3d-voice.png)](docs/mockups/shapr3d-voice.png) | [![A pointer highlights the bucket pivot and asks which joint the engineer means.](docs/mockups/freecad-clarify.png)](docs/mockups/freecad-clarify.png) |
| Preserve **5 to 6 mm** and **don’t edit the part** in the same request. | Confirm the highlighted joint before passing the task to a reviewer. |
| **Review a draft in KiCad** | **Monitor checks in Fusion** |
| [![A draft addressed to Claude Code asks for a comparison of the exposed pad and nine vias with the package drawing.](docs/mockups/kicad-draft.png)](docs/mockups/kicad-draft.png) | [![A compact panel shows two checks running below an exploded gearbox and above the Fusion timeline.](docs/mockups/fusion-status.png)](docs/mockups/fusion-status.png) |
| Check the pad, via count, reference drawing and destination. Edit the prompt or approve sending it. | Leave the model and timeline visible. Expand for evidence or hold new assignments. |

[Full-size gallery and image sources](docs/mockups/README.md) · [Voice, focus and interruption design](docs/INTERACTION.md)

## Start as a developer or agent

Read [AGENTS.md](AGENTS.md) and [STATUS.md](STATUS.md) first. Pick the guide for the requested work. The mockups illustrate behavior. Window positions, model names and controls can change.

| If you are working on… | Start here | What to verify |
| --- | --- | --- |
| Prompt quality | [Model judgment and evaluation](docs/AUTONOMY.md) · [18 synthetic cases](Tests/PromptCoreTests/Fixtures/engineering.json) | Preserve units, intent, uncertainty and limits on edits. Compare with a simple rewrite. |
| Coordination | [Skydive and the lead thread](docs/SKYDIVE.md) | Keep drafts separate from sent tasks. A late 0.50 mm result cannot answer the corrected 0.30 mm request. |
| The floating controls | [Interaction design](docs/INTERACTION.md) | Preserve keyboard focus. Show the last confirmed state if a worker goes silent. Holding new work does not cancel running tasks. |
| The optional editor | [Build guide](docs/BUILD.md) · [PromptCore](Sources/PromptCore) · [Editor instructions](Sources/PromptCore/Resources/Engineering-Prompt-Editor.txt) | Run `swift test` with a compatible Swift toolchain. These tests cover library behavior. Model quality needs separate evaluation. |

**A first task you can give an agent**

> Walk through the E7 example using synthetic inputs. Draft both assignments, then change 0.50 mm to 0.30 mm before the first clearance result arrives. Show what the engineer sees when the old result comes back. Explain which evidence is reusable and what still needs checking. Keep this a simulation and identify the smallest improvement the trial supports.

For implementation work, specify the component and the outcome you want. The [earlier product research](docs/RESEARCH.md) is available for background. Keep private drawings, project notes, account details and conversations outside this public repo.
