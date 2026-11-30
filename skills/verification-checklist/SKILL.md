---
name: verification-checklist
description: Use before saying any work is done, fixed, passing or shipped. Forces a claim-by-claim check with evidence, and separates what was observed from what was assumed.
---

# Verification checklist

## Purpose
Stop "done" from meaning "I submitted it". A claim is finished only when something was actually checked.

## When to use
- You are about to report that something works, is fixed, was sent, or was deployed.
- You are handing work to someone who will rely on it.

## Steps
1. **Write each claim as one sentence.** Example: "The report totals match the source sheet."
2. **For each claim, name the check that would prove it.** A check must be able to fail.
3. **Run or inspect it now.** Do not reuse an old result from earlier in the session.
4. **Record the evidence:** the command, file, page or number you looked at, and what it showed.
5. **Label every line Observed or Assumed.** Anything not directly looked at is Assumed.
6. **Report the table.** Lead with any claim that failed or stayed Assumed.

## Output format

| Claim | Check | Evidence | Observed or Assumed | Result |
|---|---|---|---|---|

Then one line: "Verified: X of Y. Not verified: [list]."

## Rules
- A tool saying "success" is not evidence. Look at the thing it produced.
- If a check cannot be run, write "Could not verify" and say why. Do not write "should work".
- The person who made the change should say what was checked. A different person or agent should confirm high-risk claims.
