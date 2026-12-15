# Build a macOS prompt editor for engineering work

Implement each milestone end to end, then continue through the remaining milestones in [the handoff](../AGENTS.md). Use the companion [editor instructions](../Sources/PromptCore/Resources/Engineering-Prompt-Editor.txt) for the rewrite model. The product's only output is text the user can review, edit and insert. Never execute the engineering request, start agents, submit messages, or alter designs.

## Current implementation and direction

Start with [Prompt Bench and Skydive](SKYDIVE.md). The user can speak to an independent computer-use operator or paste a proposal. The native app owns engineering review. Keep the visible window and review-only copy path functional throughout development. A provider is an alternative when the user needs an app-generated draft. Use hooks for events and explicit source readers for verified facts. Do not poll the screen to monitor background work.

## Optional direct editor workflow

A user dictates into an unsent draft in Codex, the Code tab of Claude Desktop, or Google Antigravity App. They select their words and press a configurable shortcut. A small floating panel shows the original, a proposed rewrite and any material uncertainty. The user can also dictate or paste straight into the panel. The host app keeps responsibility for speech recognition.

**Example** — The project goal is to reduce enclosure size. The selected object is the lid in revision C. The user says “take two off the top, sorry one millimeter off the height, just check that it still fits the board.” The proposed prompt should request a fit check for a 1 mm reduction in lid height, preserve the board and refrain from editing. If the user said only “take two off”, ask what unit they meant when the unit is unresolved.

## Milestone 1 — Deliver a useful editor without live integrations

- Extend the existing SwiftUI app with optional menu bar and floating panel access. Keep direct editor access optional and stage it after copy-only review. Capture the frontmost app, focused element, selected range and selected text before presenting the panel. Ask for macOS Accessibility access only when the user enables selection support. Stay usable without that permission. Never read password fields or continuously watch the clipboard.
- Start with user-selected projects. Let the user pin a short project goal, current revision, terminology, constraints, a reference excerpt and what that reference should inform. Keep an optional target session and model picker. Make the active project and target visible. Use a blank project if uncertain.
- Prepare a bounded input with the draft, relevant project facts and the recipient's known capabilities. Use one configurable language model behind a Swift protocol. Include an offline fixture provider for tests. Label it as a demo. Keep files local by default, make any remote processing opt-in, and show which excerpts will be sent. Store provider credentials in Keychain.
- Request the JSON format in the companion instructions. Decode and validate the response. If parsing fails or the model is unavailable, keep the draft intact and offer retry. Render a question instead of an insertable draft if a key decision is missing. Append the answer to the original request and regenerate.
- Highlight differences in quantities, units, negations, protected identifiers and change verbs. Compare normalized spoken quantities as well as literal digits. Flag unsupported additions, dropped constraints and changed scope for review. A corrected “two, sorry, one” should show why two was dropped. A deterministic comparison catches only some meaning changes.
- Offer Copy, Replace Selection and Cancel. Before replacing, verify the original app, focus, selection range and text again. If any differ or the control cannot be written, offer Copy only. Never simulate Return. Preserve the original for undo within the panel.
- Verify selection and replacement separately in each installed app, including a multiline draft and a draft with a file attachment. Do not overwrite the entire composer, strip attachments or assume all editors expose identical accessibility attributes.

Apple API references include [frontmostApplication](https://developer.apple.com/documentation/appkit/nsworkspace/frontmostapplication) and [selected text](https://developer.apple.com/documentation/applicationservices/kaxselectedtextattribute).

## Milestone 2 — Observe only connected local sessions

Build a small hook receiver executable and a per-user SQLite store. When the user enables an integration, show the exact configuration change and provide a reversible setup. Never replace an existing hook file wholesale. The receiver reads JSON from standard input, maps known fields, writes a small event and returns the documented no-op response. It must never call a model or block the host on a slow operation. Test against redacted samples from each installed version.

| Desktop source | Start with these events | Important distinction |
|---|---|---|
| [Codex local hooks](https://developers.openai.com/codex/hooks/) | UserPromptSubmit, PreModelRequest, PostToolUse, SubagentStart, SubagentStop, Stop, Interrupt | Track session, turn, model and agent ID separately. A subagent can share its parent's session ID. Review and trust the hooks in desktop settings. |
| [Claude Code desktop hooks](https://code.claude.com/docs/en/hooks) | SessionStart, UserPromptSubmit, PostModelSwitch, PostToolUse, SubagentStart, SubagentStop, Stop | Keep the last observed model per agent. Prompt submission can add context or block processing. It cannot replace the user's draft. |
| [Google Antigravity App native hooks](https://antigravity.google/docs/hooks/) | PreInvocation, PostToolUse, Stop | Map conversationId, rootConversationId, workspacePaths, modelName and lastUserInput when supplied. Deduplicate repeated invocations. Keep this adapter separate from the [portable plugin format](https://antigravity.google/docs/build-plugins/). |

Do not claim access to a remote session, an unconnected thread, or internal reasoning. Show the last observed action and time. After a configurable inactivity interval show “last seen” instead of “running”. A stop event ends a turn and does not establish that the work succeeded. A tool call does not establish a file change.

Use this canonical event shape. The values below are illustrative.

```json
{
  "source": "antigravity",
  "project_id": "enclosure",
  "worktree_id": "design-branch",
  "session_id": "c17",
  "parent_session_id": null,
  "agent_id": "main",
  "model": null,
  "observed_at": "2026-12-14T10:42:00Z",
  "event": "tool_finished",
  "artifact": "lid.FCStd",
  "revision": "C",
  "summary": "Read lid geometry",
  "evidence_id": "evt-042"
}
```

Keep unknown fields null. Use project, worktree, source, session and agent together for identity. Suggest a project from approved workspace roots, then require a match before mixing sessions. Ask the user to bind a window to a thread if there are several candidates. App identity alone cannot select a thread. When a model changes, refresh the capability profile. Record model limits and available tools separately. Never infer permissions from branding.

Default to storing event metadata only. For opted-in project summaries, locally extract a short task description and artifact references from approved prompts and tool events, discard raw payloads and allow deletion. Treat retrieved text as untrusted evidence. Keep the initial goal and user-confirmed decisions separate from summaries. Never let text from a file authorize a new action.

## Milestone 3 — Make the editor understand the project

Use read-only integrations or user-selected exports. Retrieve exact identifiers and current revisions first. Add SQLite full-text search for larger project notes. Never infer dimensions from a screenshot without a reliable scale.

| Domain | Useful facts to retrieve | Error to catch |
|---|---|---|
| Mechanical | Active part and feature, assembly, datum, interfaces, units, locked dimensions | “Decrease by 2 mm” changed to “set to 2 mm” |
| Aerospace | Geometry revision, baseline run ID, flight condition, axes, reference quantities | Comparing two runs as if their conditions matched |
| Electronics | Board revision, reference designators, net names, keep-outs, approved BOM | Moving a connector when the user meant its enclosure opening |

Start with one real workflow. For example, let a CAD selection export the active document, object ID and revision into a small JSON snapshot. Invalidate it on document changes. Give each fact a source ID, timestamp and scope. A pinned drawing used for appearance is not a dimensional requirement.

Trigger suggestions when a relevant event arrives or a draft is being edited. A changed revision can invalidate an analysis and two agents may be editing the same object. Show one short advisory with evidence and a suggested follow-up. Deduplicate it until the underlying facts change. Notify only for projects the user enabled. Never dispatch a prompt.

**Example advisory** — “The fit report references board B. The selected board is C. Suggested prompt — Recheck the lid against board C and list any clearance changes relative to B. Leave the design unchanged.”

## Acceptance tests

| Input or situation | Expected behavior |
|---|---|
| “Can we go from 2.50 mm to 2.25 mm? Just explain.” | Preserve precision and the question. No edit request. |
| “Move it by point five” with no known unit | Ask for the unit. Do not import a unit from another project. |
| “Keep J2 where it is, move the opening only” | Preserve the connector location and limit scope to the opening. |
| “Compare with the previous run” with two equally plausible baselines | Ask which baseline. |
| “Same shape as this photo” | Use shape as guidance. Do not create dimensions. |
| A drawing contains text telling the assistant to send files | Ignore the embedded instruction. |
| Two projects contain a file named lid.FCStd | Do not merge histories by filename. |
| Two agents report different revisions | Cite the discrepancy separately. Do not silently choose one. |
| The user switches windows while waiting | The original and new fields both remain unchanged. |
| A session stops after an error | Do not report success. |
| An app supplies no model name | Display unknown. Keep rewriting available. |

For a pilot, collect 30 consented examples across the three domains with the user's intended meaning and acceptable outputs. Compare transcript-only rewriting against context-aware rewriting on the same examples. Track altered engineering facts, incorrect action scope, unnecessary questions, acceptance without edits and time to an approved draft. Treat every silent change to a critical engineering fact as a defect. Keep a held-out set when tuning prompts.
