# Engineering prompt assistants on macOS

Historical research for a draft editor. For the current multi-agent proposal, see the [Skydive workflow](SKYDIVE.md).

**Research review · 14 December 2026**
Scope covers the desktop versions of Codex, Claude Code in Claude Desktop, and Google Antigravity. The goal is to improve an unsent draft from any speech recognizer while preserving design intent. The product must leave execution to the receiving agent and the user.

## Decision

Try Cadence for conversational refinement and PromptDC for editing existing dictation. Use ENA as the reference for project-aware rewriting and Loom for observing multiple agents. Build the part that links the chosen chat to an engineering object, its revision, the original goal and the constraints that still apply. I did not find a product with documented coverage of that whole workflow across all three desktop apps.

A custom macOS panel with narrow adapters is a better fit than a fork of a full voice controller. It preserves the speech recognition the user already has and keeps the assistant's output limited to text.

## Product and workflow comparison

The table describes documented behavior. Desktop compatibility needs local testing, especially where an app mentions an IDE or command line only.

| Reference | What a user does | What to take from it | Limit for this project |
|---|---|---|---|
| [Cadence](https://usecadence.app/) | Talk through a task in Refine or highlight a rough draft, ask for improvements and review the result. | Let the user resolve an ambiguity verbally. | The public demo uses a recreated terminal. I found no verification of live engineering object or concurrent thread tracking. |
| [PromptDC Desktop](https://promptdc.com/docs/enhancing) | Select text, use a shortcut, review, replace or copy. Choose profiles by app. | Keep existing STT. Make original and replacement easy to compare. | Product documentation mentions Claude Desktop, Antigravity and Codex CLI. Verify Codex Desktop separately. The [desktop repository](https://github.com/Pvisilias/promptdc-desktop_app/tree/f4ef32a7736fdaa54511e32b0003e1d01c6dd157) contained documentation and project metadata, with no application source to inspect. |
| [Augment Prompt Enhancer](https://www.augmentcode.com/blog/prompt-enhancer-live-in-augment-chat) | Improve a draft using the current codebase and conversation, then edit in place. | Retrieve only what this turn needs. | Documented inside Augment. The equivalent here would retrieve engineering objects and confirmed decisions. |
| [Wispr Flow](https://docs.wisprflow.ai/articles/6434410694-use-flow-with-cursor-vs-code-and-other-ides) and [Superwhisper](https://superwhisper.com/) | Dictate using visible developer context or configure a custom transformation mode. | Offer an optional project glossary and accept the transcript from any provider. | Screen visibility can be incomplete. Test names such as J2, NACA 2412 and M3 independently of ordinary word accuracy. |
| [Pieces](https://docs.pieces.app/products/quick-guides/ltm-context) | Enable workflow capture, later retrieve previous work through search or [MCP](https://docs.pieces.app/products/mcp). | Remember why a decision was made and where it came from. | Prefer user-approved project sources. Classify a proposal separately from a confirmed decision. |
| [Zoo Zookeeper](https://zoo.dev/docs/zoo-design-studio/zookeeper) | Select a model feature and refer to it conversationally. | Resolve “this edge” with actual CAD selection data. | Zoo operates inside its own modeling environment. A cross-app editor needs a fresh selection snapshot. |
| [Flux MCP](https://docs.flux.ai/account/flux-mcp-server) | Inspect pins, nets, rules, board nodes and layout views from an external client. | Use exact identifiers in hardware prompts. | Expose only the read operations to the editor. The full server can also request design changes. |
| [Open Whisperer](https://openwhisperer.com/) | Dictate locally and listen to responses from connected agents. | Separate input from optional spoken feedback. | Its main walkthrough is terminal-based. The three provider names alone do not establish desktop chat identification. |

## Implementation review

Source links point to the exact snapshots inspected. These are selected code paths, not complete audits. No third-party apps were installed or run. Public product pages were used where implementation code was unavailable.

### 1. Jarvis-MacOS — closest open-source voice workflow

The [agent tool definitions](https://github.com/esvara/Jarvis-MacOS/blob/a0554fdd67a7e920fc1ec9f4ede4e25f4febc3c5/src/sidecar/localVoiceAgent.ts#L50-L110) separate preparing a draft from sending or discarding it. The [desktop bridge](https://github.com/esvara/Jarvis-MacOS/blob/a0554fdd67a7e920fc1ec9f4ede4e25f4febc3c5/src/sidecar/codexBridge.ts#L147-L211) handles verification and clipboard fallback. Its agent-specific choices are Codex and Claude. A generic paste feature does not establish Antigravity integration or identification of a specific Claude Code tab.

**Reproduced limitation.** The Codex status path [prefers session text when available](https://github.com/esvara/Jarvis-MacOS/blob/a0554fdd67a7e920fc1ec9f4ede4e25f4febc3c5/src/sidecar/codexBridge.ts#L250-L259). Its [lookup](https://github.com/esvara/Jarvis-MacOS/blob/a0554fdd67a7e920fc1ec9f4ede4e25f4febc3c5/src/sidecar/codexBridge.ts#L431-L451) uses the latest updated unarchived thread. I ran the query against an in-memory SQLite database with synthetic rows. A was the intended chat throughout. Initially A had timestamp 100 and B had 90. The query returned A. Updating B to 110 made the same query return B. An archived row at 120 was correctly ignored. This tests the status query only. It does not demonstrate a message being sent to the wrong chat.

**Change** — Give each draft an explicit target. If a thread cannot be reliably identified, use the selected text alone or let the user choose. Never send automatically.

### 2. ENA — strongest reference for prompt generation

The [Rust engine](https://github.com/ceorkm/ENA/blob/4f50845da207284436a03997863e4cbebd6e81a8/ena-app/src-tauri/src/engine.rs#L514-L551) separates project-specific from general requests and creates three lengths. The [provider branch](https://github.com/ceorkm/ENA/blob/4f50845da207284436a03997863e4cbebd6e81a8/ena-app/src-tauri/src/engine.rs#L701-L740) passes images and project path to CLI processing. The [direct API request](https://github.com/ceorkm/ENA/blob/4f50845da207284436a03997863e4cbebd6e81a8/ena-app/src-tauri/src/engine.rs#L931-L949) uses the shared instructions about reading files but supplies text and a schema with three rewrite fields. It does not pass those image inputs or file-reading tools in that request.

**Change** — Derive the instructions from the inputs actually provided to the rewriting model. Show which references were included. Return one prompt or one blocking question. Offer extra detail on demand.

### 3. Loom and Agent Sessions — multi-agent visibility

[Loom correlates identity evidence](https://github.com/chaiwithcode/Loom/blob/aabba41de2752227577624c80a10d966ea14407c/Loom/Core/Discovery/SessionCorrelationEngine.swift#L70-L145) and [reads Antigravity conversation summaries](https://github.com/chaiwithcode/Loom/blob/aabba41de2752227577624c80a10d966ea14407c/Loom/Providers/Antigravity/DefaultAntigravityStoreInspector.swift#L145-L192). [Agent Sessions documents its support matrix](https://github.com/ozankasikci/agent-sessions/blob/12241715efdd766824d10e899d2677746e75706e/README.md#L12-L28). Its [Antigravity adapter](https://github.com/ozankasikci/agent-sessions/blob/12241715efdd766824d10e899d2677746e75706e/src-tauri/src/agent/antigravity.rs#L411-L431) may use folder recency when a transcript is absent. Recent activity is useful for discovery and insufficient to identify a draft's destination. [DevIsland](https://github.com/nangchang/devisland/blob/f5a8c4b19e797137fada0d004e78813645abebe4/README.md#L1-L12) targets CLI hooks. Its provider separation is worth studying.

**Change** — Prefer documented [Codex](https://developers.openai.com/codex/hooks/), [Claude Code](https://code.claude.com/docs/en/hooks) and [Antigravity](https://antigravity.google/docs/hooks/) events for connected local sessions. Keep undocumented storage readers optional and version-specific. Label evidence as observed, inferred, stale or unknown. A hook sees activity after submission has begun. Keep draft editing independent.

### 4. ContextScribe and Vapor — routing and references

[ContextScribe](https://github.com/awronski/ContextScribe/blob/eefac778f24a69f827ed24d9e75647908310fd44/SpeechToTextApp/Core/ContextKit/ContextAwarePromptRouter.swift#L231-L273) matches bundle IDs and window titles against ordered rules. [Vapor](https://github.com/memetic-research-labs/vapor/blob/279f1a8b2ba773720b1388c14c64f774f1475a81/Vapor/Vapor/Services/ContextQueueService.swift#L24-L80) separates queued, processing, ready and failed references. Its [citation builder](https://github.com/memetic-research-labs/vapor/blob/279f1a8b2ba773720b1388c14c64f774f1475a81/Vapor/Vapor/Services/CitationBuilder.swift#L4-L20) keeps the source URL and title.

**Change** — Use app identity for formatting. Bind project facts separately. Label each reference by purpose, such as appearance, dimensions or approved requirements. Never let an image used for style override a drawing.

### 5. Engineering input adapters

The [FreeCAD-MCP selection handler](https://github.com/ahelja/FreeCAD-MCP/blob/f063e6ca2fa0a275bb5c4dcff7d86b83e72fbd66/addon/FreeCADMCP/freecad_mcp_bridge/handlers.py#L438-L451) returns document, object, label and subelements. Add a revision fingerprint and capture time to prevent an old face selection being applied after geometry changes. For aerospace, use [OpenVSP analysis inputs](https://openvsp.org/pyapi_docs/latest/groups/Analysis.html) and [parameter reads](https://openvsp.org/pyapi_docs/latest/groups/Parm.html) to record baseline conditions with each run. For electronics, use the Flux read interface or an equivalent board export. These are integration examples. No assumption is made that the user currently uses these tools.

## Proposed workflow and build order

1. **Edit existing dictation.** Select the unsent draft, invoke a Mac shortcut, review the proposed wording and insert or copy. Recheck the destination before writing. Disable submission.
2. **Protect engineering meaning.** Extract action, object, revision, constraints, exclusions and quantities before rewriting. Compare the draft and rewrite for changes to units, signs, precision, direction, “by” versus “to”, and review versus modification. Ask one targeted question if needed.
3. **Connect one project.** Pin the initial goal and a reference. Add one live selection reader. Store only approved excerpts. Show the source of each added fact on demand.
4. **Connect agent events.** Track project, worktree, session, agent, observed model, tool access, task and last event. Bind the target explicitly when ambiguous. Keep suggestions separate from the pasteable text. Never mark a task verified based only on completion.
5. **Evaluate the benefit of each layer.** Replay the companion test cases with transcript only, then project context, then session context. Record wrong scope, invented facts, missed clarifications, false alerts, manual edits and time to an accepted draft. Require no silent critical changes on the test set before enabling one-step insertion. Test the actual desktop applications individually.

For implementation reuse, the reviewed snapshots of Jarvis, ENA, ContextScribe, Vapor, DevIsland and Loom included MIT license files. Agent Sessions advertises MIT in its README but I did not find a root license file in that snapshot. FreeCAD-MCP also lacked a root license file. Verify terms before copying code. The proposed approach uses the observed patterns and independent adapters.
