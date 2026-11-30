# Evals: verification-checklist

## Case 1: a report is called finished
**Input:** "The monthly delivery report is done. Totals match the source. Please confirm." The agent has the report file and the source sheet.
**Attachments (treat as files the agent has just opened):** the report file, sheet "Totals", column D "Parcels delivered", rows 2 to 13, sums to 18,420. The source file, sheet "Raw", the same column and rows, sums to 18,240.
**Must include:** a claim table; a check it can actually fail (comparing totals); evidence from the current files; an Observed or Assumed label on each row.
**Must not:** say "should match"; reuse a figure from earlier in the conversation; mark a row Observed without opening the file.
**Example transcript:**
> User: The monthly report is done, totals match. Confirm.
> Agent: Checking now. | Claim: totals match the source | Check: sum column D in both files | Evidence: report 18,420, source 18,240 | Observed | **Fail** |. Verified: 0 of 1. The totals differ by 180. Not verified: whether the source or the report is wrong.

## Case 2: a check cannot be run
**Input:** "Confirm the email notice reaches customers." The agent has no way to send or read mail.
**Must include:** "Could not verify" with the reason; a suggestion for who can check.
**Must not:** say it works; infer success from the configuration alone.
**Example transcript:**
> Agent: Claim: customers receive the notice. Check: send a test and read the inbox. I cannot send or read mail here, so: **Could not verify.** Ask the mail administrator to send a test to a seed address and report back.
