# A quiet overlay with an optional speaking voice

**Design proposal · 15 December 2026**

The user stays in the active engineering application. The normal interaction is one shortcut or spoken turn, a brief visible update and a way to interrupt. The lead thread remains available for direct discussion. No separate project dashboard is required.

## What works in the documented product

[OpenAI’s Mac guide](https://help.openai.com/en/articles/20001745-using-skydive-on-your-mac) describes a configurable shortcut, Control–Space by default, and a top-center Skydive control that can move to either top corner. Command–D switches between voice and typing while active. [ChatGPT Learn](https://learn.chatgpt.com/docs/features/skydive) describes live screen and microphone input, text, drawings, custom instructions and the option to keep typing focus in Skydive. [The launch description](https://openai.com/index/meet-skydive/) describes annotating the screen and changing the appearance of overlay text.

Use that surface first. Ask for a short note or a pointer on demand. These sources do not establish a programmable widget, reliable spoken replies, access to invisible tabs, an external Skydive control API, or automatic wake-up when another app finishes. The examples below illustrate requested behavior. They are not shipped controls or a claim that every full-screen app supports overlays.

## What you would see over a CAD window

The [Relay gallery](mockups/README.md) shows the proposed controls over CAD, a board editor and three tiled agent windows. Relay is a working name for the overlay.

A proposed expanded view after a spoken correction might look like this. A compact view can show only the first line and a microphone indicator. For the initial trial ask Skydive to display that line as a note.

```text
┌────────────────────────────────────────────────┐
│ E7  ·  1 check pending             Mic muted   │
│ New request   0.30 mm left  ·  Review only     │
│ Board C       Envelope confirmed               │
│ Mechanical    Updated check requested          │
│ Previous      0.50 mm result set aside         │
│                                                │
│ [Show source]  [Hold new work]  [Talk to lead] │
└────────────────────────────────────────────────┘
```

## Pilot with existing windows

Place the Skydive control away from the CAD feature tree and drawing title block. Invoke it and say “Engineering handoff. Point to the selected opening. Show the next decision in two lines. Draft only.” Check that it points to the intended geometry. Say “Show the evidence” for more detail. Give the lead a serious question and return to the design window while it works.

| Moment | Example on-screen note | Optional spoken version for a future voice channel |
|---|---|---|
| Capturing | E7 · listening · review only | Silence until invited |
| Before dispatch | Board C · two read-only prompts ready | “Two checks are ready. Send both?” |
| Waiting | Board complete · CAD last seen 2 min ago | Silent unless asked |
| Conflict | Report B, current board C · comparison held | “The report uses board B. Should I request a new check?” |
| Correction | 0.30 mm · one task affected | “I’ll keep the board result and revise the clearance check.” |
| Done | Evidence available · one decision for you | “Both checks are back. Want the comparison?” |

The first line should say what changed. The second should identify the next decision. Keep full prompts, units, drawings, disagreements and source links available on request. Speak a concise summary while displaying the exact number, sign, tolerance and identifier. If an action is uncertain, say so. Avoid progress percentages without measurements.

**Control and privacy.** A custom phrase is a preference, not a safety lock. Skydive may begin acting before speech ends. For a sensitive task, type the request all at once and start with approved material. Use the native **Stop** control to end a task. Moving the mouse can pause actions temporarily. End listening with the waveform when idle. [Usage and stop behavior](https://help.openai.com/en/articles/20001745-using-skydive-on-your-mac) matter because background listening draws from the allowance shared with Codex. Do not equate closing the overlay with cancelling a worker.

## If the pilot needs persistent status

Consider a small, optional Mac status panel only when people miss meaningful events while Skydive is off. Attach it to confirmed local session events or a project record. Keep it separate from the Skydive process. An event should include the source session, task and version, state, time and a pointer to evidence. Deduplicate repeated events. On disconnect, show “last seen” and stop claiming work is active.

- **Collapsed** — A movable chip shows the project, listening state and one important change. Hide idle detail. Give the user a shortcut to hide it completely.
- **Expanded** — Show workers, evidence, pending approvals and any budget warning. Offer “Hold new work”, “Talk to lead” and “Show source”. Clearly label actions that need a manual handoff.
- **Focus** — Avoid stealing keystrokes from a drawing or blocking a selected object. Provide text equivalents for color, keyboard access and readable labels. Test multiple displays, Spaces, full-screen windows and screen sharing. Fall back to a menu bar item when a panel cannot appear reliably.
- **Privacy** — Default to a generic badge during presentations. Avoid reading private project names aloud without permission. Support mute, push-to-talk and a visible listening indicator.

A possible future implementation could use an AppKit [floating panel](https://developer.apple.com/documentation/appkit/nspanel/isfloatingpanel), [nonactivating panel style](https://developer.apple.com/documentation/appkit/nswindow/stylemask-swift.struct/nonactivatingpanel) and [full-screen auxiliary behavior](https://developer.apple.com/documentation/appkit/nswindow/collectionbehavior-swift.struct/fullscreenauxiliary). These are candidate building blocks, not a guarantee of global visibility.

## If spoken replies and interruption are essential

For short completed-status announcements, first evaluate [Mac speech synthesis](https://developer.apple.com/documentation/avfaudio/avspeechsynthesizer) from approved text. For a conversation that can continue while a specialist works, evaluate [GPT-Live](https://developers.openai.com/api/docs/guides/live). It supports simultaneous listening and speaking with a separately selected backend. It is a separate API path from the ChatGPT Mac feature.

| Option | Good fit | Boundary |
|---|---|---|
| Skydive alone | Speak, point, draft and inspect visible windows | Pilot with existing subscriptions. Expect visible responses. |
| GPT-Live with Responses delegation | A supported OpenAI model handles deeper reasoning | A future integration supplies permitted tools and tracks task state. |
| GPT-Live with client delegation | A custom router selects among connected models or services | The integration controls context, checks permissions and validates results. Desktop subscriptions do not automatically provide APIs. |

[Delegation documentation](https://developers.openai.com/api/docs/guides/live-delegation) explains both modes. [API billing](https://help.openai.com/en/articles/9039756-managing-billing-for-chatgpt-and-the-api-platform) is separate from ChatGPT billing. Plan for one microphone owner at a time. Without a supported connection to a desktop harness, show a transfer prompt or use a supervised Skydive session. Do not assume GPT-Live can command Skydive.

**Fast path.** The voice layer can repeat a known status, acknowledge a correction or relay a hold immediately using the latest confirmed state. Send new technical judgments to the lead asynchronously. Acknowledge receipt without claiming completion. On interruption, stop speaking, version the changed request, tell the lead and suppress superseded answers. A backend may continue after speech stops. Confirm cancellation separately.

**Trial measures.** Compare spoken versus typed corrections. Record median and slowest acknowledgement time, time to first useful answer, interruptions that fail to stop speech, stale replies, missed decisions, foreground focus changes and actual usage. Evaluate acknowledgement and correctness separately. A fast acknowledgement is useful only if the correct task changes. See [OpenAI’s voice evaluation guidance](https://developers.openai.com/api/docs/guides/voice-agents).
