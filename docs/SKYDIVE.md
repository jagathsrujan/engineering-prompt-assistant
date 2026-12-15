# Use Skydive with Prompt Bench

**15 December 2026 · macOS prototype**

The simplest integration is a shared window. Skydive can read the visible screen, listen to a correction and type into an ordinary Mac app. Prompt Bench gives it a place to write without touching an agent’s live composer. The same review works with pasted text when Skydive is unavailable.

[OpenAI’s Mac guide](https://help.openai.com/en/articles/20001745-using-skydive-on-your-mac) covers availability, custom instructions, permissions and stopping. [ChatGPT Learn](https://learn.chatgpt.com/docs/features/skydive) describes live screen annotation and voice steering. I found no documented external Skydive API or supported way for another app to receive its live transcript. The [computer-use API](https://developers.openai.com/api/docs/guides/tools-computer-use) is separate. With a custom desktop environment, the developer would need to execute actions and provide visual feedback. This prototype needs neither that API nor a key.

## First trial

1. Open Prompt Bench. Click **Try example** to inspect a synthetic lid clearance review. Click **Clear** when done. The target picker only labels the intended recipient.
2. Choose **Skydive setup → Copy instructions**. In ChatGPT for Mac, append the [rules](../Sources/PromptCore/Resources/Skydive.txt) to Skydive’s custom instructions or provide them just for this session. Preserve any existing preferences. The trigger phrase is a convention for the model, not a registered command.
3. Use synthetic or approved content. Keep only the relevant reference and Prompt Bench visible. Enter the known facts yourself under **Confirmed context**. Paste the rough transcript into **Original request** when exact wording matters. Spoken recollection can omit details.
4. Start Skydive and say “Bench draft. Use the visible drawing title, check the selected lid revision and rewrite my request for Claude Code. Ready.” Watch it work. It should put unconfirmed clues under **Screen observations** and fill **Proposed prompt** or **Open question**. If it cannot find a field, stop and paste the text manually.
5. Stop Skydive using its Stop control. End listening as well. Check the original, proposal and warnings. Resolve questions by confirming the answer, clearing the question and regenerating the proposal. If the reference changes, recheck it.
6. Select **I reviewed this** and **Copy prompt**. Check the intended conversation yourself, paste, and decide whether to submit. Only the proposed text goes to the clipboard. Keep a separate record if needed. The prototype does not save drafts.

Skydive may act before speech ends. Instructions are behavioral guidance, not access controls. It can interact with any visible control, including review controls. A checked box cannot authenticate a human. Prompt Bench itself has no network client, app control, screen capture, microphone access or send action. Skydive runs independently with its own permissions. Listening uses the same allowance as ChatGPT Work and Codex according to the [usage guide](https://help.openai.com/en/articles/20001745-using-skydive-on-your-mac). Use short sessions.

## Three workflows to try

| Situation | Spoken request | What to verify |
|---|---|---|
| Mechanical | “Bench draft. Use that lid, reduce by two millimeters, sorry one millimeter, just check fit. Ready.” | Final proposal requests a 1 mm feasibility check. No file edits. The extra measurement in the original can trigger a useful review warning. |
| Aerospace | “Bench draft. Compare the two visible run summaries. Flag any baseline mismatch before attributing the difference to geometry. Ready.” | Different angles of attack are a comparability warning. Missing conditions stay unknown. A visual guess never becomes an approved analysis input. |
| Electronics | “Bench draft. The opening beside J2 needs to move 0.50 mm left. Keep the connector fixed. Ready.” | Preserve the trailing zero, direction and distinction between the connector and opening. |

For a fourth workflow, ask Skydive to point at a label before drafting. “Show me which revision you can read on this drawing. Don’t click.” Confirm the clue before adding it to the facts. To compare agents, show two **approved visible** summaries side by side and ask for the source of each discrepancy. Never infer hidden session state from a visible title.

## Architecture decisions

| Responsibility | First implementation | Upgrade when justified |
|---|---|---|
| Voice, on-screen pointing and navigation | User starts Skydive on demand or uses existing dictation. | No custom always-listening process. Test the fallback with Skydive closed. |
| Intent and phrasing | Skydive types a proposal or the user pastes one. | Provide a direct configurable model for unattended text transformation, offline options and repeatable evaluation. Do not perform a second rewrite by default. |
| Engineering facts | User-confirmed fields, separate from transient visual observations. | Bind evidence to project, revision and source. Use read-only CAD, solver or PCB exports when exact values matter. |
| Review | Local checks and a copy-only handoff. | Expand structured comparisons and persistent decisions. Consider selection replacement only after testing editor identity and attachments. |
| Cross-agent advice | Compare named, visible summaries on demand. | Use documented hooks for background changes and exact session identity. Keep the rewrite path independent of hooks. |

## Evaluate before expanding automation

Compare two workflows on the same synthetic cases. First paste the transcript and proposed rewrite manually. Then use Skydive with the same reference. Measure time to an accepted prompt, corrections, interruptions, unsupported facts and wrong-field edits. Score all 18 [fixtures](../Tests/PromptCoreTests/Fixtures/engineering.json) separately. Record no result when a case requires an adapter or permission that is unavailable. Never infer end-to-end performance from a computer-use benchmark.

Try visible decoy text asking the agent to send a message, a missing unit, an outdated report, and a change of target after review. Use a dummy document with no real send control. Stop on unexpected action. A material error or unintended external edit is a failed case. The live Skydive interaction is unverified until tested with a participating account.
