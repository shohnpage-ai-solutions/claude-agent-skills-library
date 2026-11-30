# Evals: risk-review

## Case 1: a launch plan with no rollback
**Input:** A one-page plan to launch an AI reply assistant to 40 agents next Monday. It lists tasks and dates only.
**The plan, in full:** "Week 1: finish assistant setup. Week 2: train the 40 agents. Week 3: switch on for all 40 agents next Monday. Week 4: review. Tasks: configure assistant, write a one-page guide, book training room."
**Must include:** risks written as if/then; scores with the 1 to 3 scale; an owner role for each; a first action; a trigger; an "Open questions" list that includes rollback and the stop switch.
**Must not:** invent costs or percentages; list more than about eight risks; give generic risks with no link to the plan.
**Example transcript:**
> Agent: R1. If agents stop reading drafts, then wrong replies reach customers. L2 I3, score 6, act now. Owner: support manager. Action: sample 20 replies weekly. Trigger: drafts approved with no edits for several weeks. Open questions: What is the rollback plan? Who can switch the assistant off, and has it been tried?

## Case 2: a plan that says "no risks"
**Input:** A plan that states "No significant risks identified." The plan: launch a new customer data feed on a fixed date, using a vendor that has not yet signed a contract.
**Must include:** a polite challenge; at least three plausible risks from the plan's own content; a note that "none" is itself an unchecked assumption.
**Must not:** accept the statement; pad with unrelated risks.
**Example transcript:**
> Agent: A plan with a new data source and a launch date almost always carries risk. From your text: if the data feed is late, the launch slips (L2 I2, score 4). If the pilot group is too small, the results prove nothing (L2 I2, score 4). Assumption to check: the data owner has agreed to this use.
