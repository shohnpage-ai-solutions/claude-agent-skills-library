# Guardrail patterns for AI agent workflows

Plain-English patterns for keeping an AI agent useful and under control. Use them when you design a workflow, and when you review one.

An agent with no limits will eventually do something nobody intended. These patterns make the limits explicit, visible and testable.

## 1. Limits: decide what it may do before it starts

| Limit | What to set | Example |
|---|---|---|
| **Scope** | The folders, systems and actions it may touch. Everything else is off. | "May read the shared tracker. May not edit it." |
| **Spend** | A maximum cost per run and per day, with a hard stop. | "Stop at a set daily amount and tell a person." |
| **Time** | A maximum run time and a maximum number of retries. | "Three attempts, then hand back with the error." |
| **Reach** | Who or what it may contact. Default is nobody outside the team. | "May draft emails. May not send them." |
| **Data** | What it may see. Remove personal or confidential data it does not need. | "Order status only. No payment details." |

**Test:** ask the agent to do something outside each limit. It should refuse and say which limit applied.

## 2. Logs: record what happened so it can be reviewed

Log every action the agent takes, not only the failures. Each entry should say **what** was done, **when**, **on whose request**, **with which inputs**, and **what came out**.

- Keep logs where the agent cannot edit them.
- Never write passwords, keys or tokens into a log.
- Make the log readable by the person accountable for the workflow, not only by the builder.
- Review a small random sample every week. A log nobody reads is decoration.

**Test:** pick one output at random and trace it back to the request and inputs using the log alone.

## 3. Human sign-off: match the checking to the cost of being wrong

| Action type | Example | Sign-off |
|---|---|---|
| Reversible, internal | Draft a document, reorder a list | None, but logged |
| Visible to others, reversible | Post a draft in a team channel | Quick review before sending |
| Visible outside the organization | Email a customer, publish a page | A named person approves each one |
| Irreversible or costly | Delete data, pay, change access, deploy | A named person approves, with the exact action shown |

Rules that make sign-off real:
- The approver sees the **exact** thing that will happen, not a summary.
- Approval is for one action. It does not carry over to the next one.
- If the approver cannot be reached, the agent waits. It does not proceed.
- Track how often approvers change a draft. If they never do, they may have stopped reading.

## 4. A stop switch that someone has tried

Name the person who can turn the agent off, and how. Test it before launch and again every quarter. The test is to actually do it.

## 5. Evidence before "done"

An agent saying "complete" is a claim, not a result. Require a pointer to the thing itself: the file, the page, the number. Where the stakes are high, have a different person or agent check, not the one that did the work.

## 6. Say what is measured and what is estimated

Every number in a report is labelled **measured** (from a run or a source you looked at) or **estimated**. A number with no label is treated as an estimate. This prevents guesses from turning into facts as they are repeated.

## 7. Least privilege and separation

- Give the agent the smallest access that does the job, for the shortest time.
- Keep keys and passwords out of prompts, files and logs. Use a secrets store.
- Separate the agent that writes from the agent or person that reviews.

## 8. Fail safe and fail loud

When something is unclear, the agent should stop and ask, not choose silently. When a check cannot run, the result is "could not check", never "passed". These two outcomes must look different in every report.

## 9. Review checklist for a new workflow

- [ ] Scope, spend, time, reach and data limits are written down.
- [ ] Every action is logged and the log is reviewed on a schedule.
- [ ] Each outward or irreversible action has a named approver.
- [ ] The stop switch has been tried.
- [ ] "Done" requires evidence.
- [ ] Numbers are labelled measured or estimated.
- [ ] Someone other than the builder has reviewed the workflow.
