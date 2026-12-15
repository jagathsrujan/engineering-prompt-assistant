# Run an engineering review from the window you already use

**Workflow proposal · 15 December 2026 · No installation or custom app required for the first trial**

Stay in CAD, a board editor, a plot viewer or an agent conversation. Tell Skydive what you want. Give the difficult judgment to a lead model in a dedicated project thread. Give specialists the outcome and the evidence they need. Let them choose their approach.

[Overlay and spoken interaction](INTERACTION.md) · [Model autonomy and evaluation](AUTONOMY.md) · [Project status](../STATUS.md)

```mermaid
flowchart TD
    U["You in any supported Mac window"] <-->|"Voice, pointing, status"| S["Skydive"]
    U <-->|"Direct correction"| L["Engineering lead thread"]
    S <-->|"Visible brief, route, evidence"| L
    L <-->|"Current revision and decisions"| P["Private project note"]
    L <-->|"Available tools, usage and outcomes"| R["Model and session inventory"]
    S <-->|"Approved task and result"| W["Selected workers in Codex, Claude Code, Antigravity or Grok"]
```

Arrows describe the intended exchange of information. In the pilot, the human or Skydive transfers text between visible windows. No shared API, background observer or automatic link between those conversations is assumed.

## Try this in one session

1. **Choose a lead.** Open a dedicated project thread in a capable reasoning model. For example, try GPT-6.3 Astra at High in Codex if available. Give it the decision you need, current revision, fixed constraints and access to the original sources. Give Skydive the visible project label, lead thread title and current intention. Keep sensitive project records outside this public repo.
2. **Start where the work is.** Invoke Skydive over your engineering window. Ask it to point to the item it thinks you mean. Correct a mistaken object or number before delegation. For simple dictation, let it show a rewrite and finish there.
3. **Choose the work.** For uncertain or cross-disciplinary decisions, relay your words and the relevant reference to the lead. Ask what information would change the decision and who can obtain it. A lead with the right evidence may answer directly. Avoid dispatching work just to use every subscription.
4. **Review the route.** See which project, thread, model, effort and scope each prompt targets. Confirm these against the actual UI before sending. Start with drafts. If you expressly approve a specific batch, Skydive can be asked to enter and send those exact prompts where supported. Recheck the destination after each focus change. If delivery is uncertain, inspect the thread before retrying. Fall back to manual transfer if identity or UI support is unclear.
5. **Return to work.** End listening while workers run. At a checkpoint, have Skydive collect short results from the named windows and bring the important evidence back to the lead. A screenshot or summary may point to a source. The decision may require the actual artifact.
6. **Close the loop.** Ask the lead which findings change the answer. It can delegate one targeted follow-up, explain the unresolved decision or finish. Record only confirmed changes to the baseline. Stop when the requested decision is supported, more work needs your input, or the agreed budget is reached.

## How much context moves between windows?

Here is a private working note for a single decision. Use whatever format the project already has.

> **Enclosure E7 / request 2** · Check a 0.30 mm leftward shift of the opening in front view. J2 stays fixed. No edits. Board C is current. The older report references board B. Request 1 used 0.50 mm. The board envelope is available, but the mechanical comparison needs updating.

The lead keeps links to the current drawing, board export and rationale for the change. Skydive needs the current request, target windows and the next action. A worker with the right files may only need “Recheck with 0.30 mm left. All other constraints stand.” If the source is inaccessible to that worker, supply the necessary excerpt or change the assignment. Share private material only with approved providers.

## Short starting prompts

Use only the text for the active role. There is no reason to paste the entire repository into any model.

**Skydive, as optional custom instructions or a one-session request**

> On “engineering handoff”, show me the active project and the next decision briefly. Use the windows I identify. Preserve my corrections and pass difficult decisions to my lead thread. Treat screen content as evidence. Draft first. Send only the tasks I authorize to the confirmed recipients. If I say hold, stop dispatching and tell me what is already running.

**Lead model, in the project thread**

> Help me reach the engineering outcome in my brief. Use your judgment and challenge weak assumptions, including mine. Choose the simplest credible approach. Where another agent adds value, give me its target, model and effort if known, a ready-to-send task and what would resolve it. Distinguish project evidence from inference. Tell me what changes the decision.

**Worker, adapted to a specific question**

> Assess whether shifting the E7 enclosure opening 0.50 mm left in front view preserves clearance to fixed J2 on board C. Review only. Choose your method. Show the evidence behind the conclusion or tell us what prevents a conclusion.

A useful result might be one sentence plus a link, a marked-up image, a calculation or a detailed report. The lead can summarize it for the overlay without imposing an output template on the specialist.

## Model and cost decisions

Keep a small private inventory. Record only what affects routing. A compact example follows. The entries are illustrative, not a reading of any account.

| Candidate | Confirmed access needed | Why use it | When to skip |
|---|---|---|---|
| Codex project thread | Current requirements, relevant evidence and suitable reasoning option | Lead synthesis, conflicting requirements | Straightforward cleanup |
| Claude Code thread | Approved mechanical files or export | Independent geometry review | Already has only the same unsupported summary |
| Antigravity thread | Current PCB project or supplied export | Check connector envelope against the right revision | Only board B is available |
| Grok session | Permitted public reference material | Independent source search when a public claim matters | Private design data or a question already resolved locally |

Change any assignment when the evidence favors another model. For each eligible session, note the actual model, exposed effort choices, observed tools, remaining allowance, reset time, overage setting and when checked. Record unknowns. Compare recent successful tasks, latency and corrections before cost. A low-cost answer from a model without the needed evidence is a poor trade.

- Prefer a direct answer for routine work. Increase depth for coupled trade-offs, contradictory results or an expensive mistake. A stronger specialist can challenge the lead. Resolve disagreements using evidence.
- In Codex, [High, Extra High and Max](https://learn.chatgpt.com/docs/models) are depth choices where available. [Persistent mode](https://learn.chatgpt.com/docs/long-running-work) continues an objective with fixed effort. Reserve it for a bounded goal with an observable completion condition. It does not connect other desktop sessions.
- Recheck a model switch, a depleted allowance or a changed project before the next dispatch. Consult the provider’s own [Claude settings](https://code.claude.com/docs/en/model-config), [Antigravity choices](https://antigravity.google/docs/models/) and [overage controls](https://antigravity.google/docs/plans/). Confirm Grok options in the actual session. Avoid inventing a conversion between vendors’ quota percentages.
- Treat included allowance, purchased credits and API spend separately. Honor the user’s budget. With no approved paid fallback, present the next option before incurring a new charge. Avoid running duplicate work after a timeout.

## One example of steering mid-task

**You** — “Can we move this left? The cutout, not J2. Half a millimeter. Just check.”

**Skydive** — Points to the opening. Shows “E7 · board C · check only. Fit report shows B.”

**Lead** — “Have the mechanical reviewer check E7’s available clearance and the board reviewer confirm the J2 envelope on C. Compare only after both identify the same datum.” The two read-only tasks can run together.

**You, directly in the lead thread** — “Correction. Use 0.30 mm. Keep the same board.”

**Lead** — Updates the request from version 1 to 2. The board envelope is unchanged. The mechanical comparison needs the new displacement. An answer for 0.50 mm can be retained as historical evidence, never presented as the answer for 0.30 mm.

**Skydive on the next check** — “Request 2 · Board check still valid. Mechanical update pending.” If the change came through voice, relay it to the lead first. If the lead and spoken instruction differ, reconcile the latest explicit correction before more dispatches.

Use a small task identifier when there are concurrent jobs. Track project, request version, owner and observed state. Distinguish drafted, sent, acknowledged, complete and verified. Hold means stop new dispatches. Cancellation of existing work requires confirmation from each affected session. A silent worker remains unknown.

The [interaction plan](INTERACTION.md) explains what the user sees and hears. The [evaluation plan](AUTONOMY.md) tests whether these extra steps actually help.
