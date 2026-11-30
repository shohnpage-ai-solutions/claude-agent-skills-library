# claude-agent-skills-library

Reusable agent instructions, safeguards and checks for building dependable AI workflows.

**Who this is for:** project managers, team leads and builders who use AI agents for real work and want them to behave predictably. You do not need to code to read the skills.

## What a skill is

A skill is a short instruction file that tells an AI agent how to do one job well, such as writing a status update or checking a claim before calling work done. The agent reads it when the job comes up, so you get the same careful approach every time instead of re-explaining it.

## Quick start

1. **Pick one skill** from the index below. Start with `verification-checklist`.
2. **Copy its folder** into your Claude Code skills folder, so the file ends up at `.claude/skills/verification-checklist/SKILL.md` (project level) or the same path under your user folder.
3. **Try it.** Ask the agent: "Use the verification checklist on the work you just finished." Compare the answer with the example cases in [evals/verification-checklist.md](evals/verification-checklist.md).

## Library index

### Quality and safety
| Skill | What it does |
|---|---|
| [verification-checklist](skills/verification-checklist/SKILL.md) | Checks each claim of "done" against evidence, and separates observed from assumed |
| [claims-and-sources-check](skills/claims-and-sources-check/SKILL.md) | Lists the factual claims in a draft and labels each sourced, unsourced, contradicted or stale |

### Planning and risk
| Skill | What it does |
|---|---|
| [risk-review](skills/risk-review/SKILL.md) | Turns a plan into a scored, owned risk list and lists what the plan leaves unanswered |
| [decision-record-writer](skills/decision-record-writer/SKILL.md) | Records why a choice was made, without inventing options or reasons |

### Communication
| Skill | What it does |
|---|---|
| [status-update-writer](skills/status-update-writer/SKILL.md) | Turns messy notes into a short green, amber or red update with clear asks |
| [plain-english-rewrite](skills/plain-english-rewrite/SKILL.md) | Rewrites technical text for a non-specialist without adding facts |

### Handoff and follow-up
| Skill | What it does |
|---|---|
| [handoff-note](skills/handoff-note/SKILL.md) | Writes a note a newcomer can act on with no other context |
| [meeting-actions-extractor](skills/meeting-actions-extractor/SKILL.md) | Pulls decisions and owned actions from meeting notes, and flags what has no owner |

## Guardrail patterns

[guardrails/guardrail-patterns.md](guardrails/guardrail-patterns.md) explains, in plain English, how to keep an agent under control: **limits** on what it may do, **logs** of what it did, and **human sign-off** matched to how costly a mistake would be. It ends with a review checklist for a new workflow.

## How each skill is tested

- **Every skill has an eval file** in [evals/](evals/README.md) with at least two invented cases. Each case lists what a correct answer must include, what it must never do, and an example transcript.
- **A reviewer who did not write the skill** runs each case, ticks every line and records the result. The intended practice is to run each case at least twice. Results so far, from a single run, are in [evals/RESULTS.md](evals/RESULTS.md).
- **An automatic structure check** runs with `tools/validate.sh`. It confirms each skill has a matching name, a description, a manifest entry and an eval file with two cases. It does not judge answer quality, which needs the manual run.

The manifest in [manifest.json](manifest.json) lists every skill, its category and its eval file.

## Contributing

Suggestions are welcome as issues. A new skill needs a `SKILL.md`, a manifest entry and an eval file with two cases that include a "must not" line. Keep examples invented and keep names, figures and links generic.

## About the data

All example data in this repo is made up. Nothing here comes from a real client, employer or person.

## Contact

Shohn Page, shohn.projectmanager@gmail.com

## License

MIT. See [LICENSE](LICENSE).
