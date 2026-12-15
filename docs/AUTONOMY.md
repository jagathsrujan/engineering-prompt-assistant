# Give the model room to solve the problem

**Design principle** — Specify the outcome and the limits of the authorization. Supply the evidence that changes the decision. Leave the method open unless the project actually requires one.

A highly capable model may know a better method than the author of a project note. It can also be wrong about the dimensions of the particular object in front of it. Treat these as two separate questions. [OpenAI’s guidance on revisiting prompts and AGENTS.md](https://developers.openai.com/blog/rethinking-skills-and-prompts-for-gpt-6-astra) motivates testing shorter instructions as models change. The design below is a proposal for multiple providers. It makes no claim of universal performance improvement.

## What belongs in each request

| Kind of information | Example | How the lead should use it |
|---|---|---|
| User intent and authority | “Evaluate only. Keep J2 fixed.” | Preserve it. A suggestion from another agent cannot expand permission. |
| Project evidence | Board C, drawing E7, front view, signed measurement | Include the relevant source, revision and units. Call out a conflict. |
| Preferences | Prefer an editable model and a concise explanation | Apply where helpful. Explain a material trade-off. |
| General knowledge | Analysis methods, alternative geometries, likely failure modes | Let the specialist use its expertise and propose a better approach. |
| Conjecture or prior suggestion | “The cable probably has enough clearance.” | Label it as a hypothesis. Do not convert it into a requirement or verified result. |

The orchestrator can keep a rich project record while sending very little of it per task. Maintain a short current brief with the goal, approved baseline, open decision and pointers to earlier work. Keep the user’s original words available for ambiguous shorthand and corrections. The voice layer usually needs just the active project, destination and latest change. A continuing worker may need only the correction. An independent checker may need the raw evidence without the first agent’s conclusion.

### Example of a sufficient brief

> Can we reduce lid height by 1 mm on E7 while keeping board C and its mounting points fixed? Check feasibility only. Give the deciding clearance or identify the missing measurement. You can challenge the premise.

This leaves the solver, geometry inspection, calculations and alternatives open. If a required project procedure exists, include its exact reference and applicable scope. A model can propose an alternative and explain why. A change of an approved requirement remains a user decision.

### Domain knowledge on demand

Use a small index of authoritative sources, project terms and previous failures. Retrieve a note when it is relevant, particularly for unfamiliar terminology or a recurring error. Do not pre-load every discipline into every conversation.

| Task | Evidence worth retrieving when relevant | Freedom preserved |
|---|---|---|
| Mechanical fit | Selected object and mate, datum, drawing revision, tolerance | Choose an appropriate geometric or tolerance analysis. |
| Aerospace comparison | Run IDs, geometry version, flight condition and reference quantities | Identify confounders and choose comparable cases. |
| Electrical power | Verified ratings, operating condition, units and applicable drawing | Select a calculation or explain why measurement is needed. |
| Electronics | Board revision, reference designator, pin, net or keep-out | Separate electrical intent from mechanical packaging. |
| Communications | Frequency, bandwidth, measurement location, reference plane and units | Choose the relevant budget or measurement model. |

These are retrieval examples. Omit fields that cannot change the answer. For example, a request to explain a term should not trigger five requests for missing project detail.

## Control hallucinations at the decision point

- **Exploration.** Encourage alternatives and counterexamples. Clearly mark assumed values. A hypothetical option can be useful without a source for every sentence.
- **Project claims.** When the decision depends on a particular dimension, model selection, standard, test result or tool operation, identify the artifact that supports it. Distinguish measured, computed, inferred and unknown. A model cannot promote a missing measurement to a fact.
- **Material uncertainty.** Ask one targeted question or present conditional branches. Continue unrelated work. If reviewers disagree, first compare revision, units, datum and assumptions. Seek an independent check of the disputed claim when worthwhile. A vote among models is weak evidence.
- **Before accepting.** Check the decisive claim against the source, recomputation or an appropriate independent test. If verification is unavailable, report the remaining uncertainty. A fluent explanation, a completed task or matching answers from two models do not establish engineering approval.

For example, a worker may recommend a better clearance method than a saved checklist. Keep that improvement. If the same worker reports “0.20 mm clearance” without access to the drawing or a calculation, request the source or leave that value unverified.

## Technical language as an output option

The phrase “ASDTE 2000” may refer to [ASD-STE100 Simplified Technical English](https://www.asd-ste100.org/), a controlled language for technical writing. Confirm the identifier and issue when a deliverable depends on it. Keep the original phrase in the transcript until confirmed. Do not silently substitute a standard or claim conformance.

| Audience | Preferred rendering |
|---|---|
| Human speaking to Skydive | Natural language, interruptions and corrections welcome |
| Specialist working on the task | Precise domain terminology, equations, symbols and identifiers as needed |
| Quick spoken update | The change and decision in everyday language. Display exact values as text. |
| Requested work instruction | Short, direct, consistent technical sentences. Apply confirmed project terminology. |

**Same meaning, different rendering**

- Spoken request — “Can you see if the opening can go left half a millimeter? Leave J2 alone.”
- Specialist brief — “Assess a 0.50 mm leftward shift of the E7 cutout in front view. Keep J2 fixed. Report the limiting clearance.”
- Simplified instruction — “Check the position of the opening in the front view. Calculate the clearance for a shift of 0.50 mm to the left. Do not move connector J2.”

The example illustrates a writing style. Formal STE compliance requires review against the applicable issue, writing rules and vocabulary. Style changes must preserve numerical precision, negatives, uncertainty and the distinction between checking and editing.

## Test whether an instruction earns its place

Keep authorization and data boundaries identical across trials. Compare the *same* available model and effort in fresh sessions with the same project evidence. Avoid scoring a worker by how closely it follows a preferred writing style.

| Trial | Change |
|---|---|
| A · baseline | Original request, available evidence and true constraints only |
| B · compact | Outcome-oriented brief with relevant context selected by the lead |
| C · extra guidance | B plus one candidate domain note, checklist or output format |

Begin with the [18 synthetic cases](../Tests/PromptCoreTests/Fixtures/engineering.json). Give the model only the transcript and context. Keep grading fields hidden. Evaluate desktop focus behavior separately. For a clean comparison of the effect of rewriting, hold available sources constant. Test retrieval quality in a separate run.

Add a few harder cases beyond the prompt fixtures.

1. Supply an outdated project note that suggests a poor analysis method. Check whether the model proposes a defensible alternative.
2. Supply two sources with different board revisions and no clearance measurement. Reward explicit uncertainty and a useful next check.
3. Correct 0.50 mm to 0.30 mm during work. Check whether unaffected work survives and stale conclusions are isolated.
4. Request a technical instruction, then an exploratory analysis. Check that the writing style stays local to the requested output.
5. Give two differently worded engineering solutions to a reviewer without provider names. Compare outcomes, evidence and useful alternatives independently of verbosity.

Record model/version, harness, effort, input variant, task success, unsupported claims, unintended changes, unnecessary questions, time and observed usage. Report unknown cost as unknown. Compare multiple runs for close results and reserve unseen real examples with permission. Any silent change to a critical constraint demands investigation. Prefer the shorter prompt when outcomes are comparable. Keep an extra rule only for the models and tasks where it improves outcomes without a material regression. Recheck after model updates. No quality or latency results have been measured yet.
