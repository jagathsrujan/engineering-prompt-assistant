# Project status

**15 December 2026 · Planning and evaluation**

The current deliverable is a workflow design with [five macOS mockups](docs/mockups/README.md). The proposed overlay and voice paths are unimplemented. No desktop settings, agent permissions or subscriptions need to change to read this plan.

## Suggested next experiment

Try one synthetic [Skydive handoff](docs/SKYDIVE.md) with a lead and two workers. Switch a constraint while the work is in progress. Compare the corrected outcome with the original and check the evidence. Use [the evaluation plan](docs/AUTONOMY.md) to determine if additional instructions help. Choose future work from observed failures.

| If the trial shows… | Consider… |
|---|---|
| The existing overlay works well | Keep the workflow as short prompts and project notes |
| You miss background events | A small [status widget](docs/INTERACTION.md) fed by confirmed events |
| You need to talk while a specialist works | Test delegated speech with an independently selected backend |
| Domain notes make solutions worse | Remove them from default prompts and retain only the useful references |
| The wrong part or revision is chosen | Add authoritative selection and revision data before more automation |

## What is verified

- The original Swift library had six passing tests and a successful release library build on 14 December 2026. These tests cover structural behavior only.
- On 15 December 2026 all six library tests passed again with the shorter prompt resource.
- Product research, workflow examples, prompt guidance and the evaluation design are written. No live Skydive dispatch, multi-provider benchmark, technical-language compliance review or voice latency trial has been performed.

The [optional editor](docs/BUILD.md) remains available as a separate design if explicitly requested.
