# Evals

Each skill has a file here with at least two cases. Every case is invented: the company, people and figures are made up.

## A case has four parts
- **Input:** what the user gives the agent.
- **Must include:** things a correct answer contains. Each is a yes or no check.
- **Must not:** things a correct answer never does. These catch the failures that matter most, such as inventing facts.
- **Example transcript:** one acceptable exchange, so a reviewer can see what good looks like.

**Example transcripts are abridged.** They show the shape of a good answer, not every section a skill requires. Judge against the "Must include" and "Must not" lines.

## How to run one
1. Give the Input to an agent with the skill loaded.
2. A reviewer who did not write the skill ticks each "Must include" and "Must not" line. A different model or a person both work.
3. A case passes only if every line passes. Record the result and the date in [RESULTS.md](RESULTS.md).
4. Run each case at least twice. A skill that passes once and fails once is not reliable.

## What the automatic check covers
`tools/validate.sh` checks the structure only: each skill has a matching name, a description, a manifest entry and an eval file with two cases. It does not judge answer quality. That needs the manual run above.
