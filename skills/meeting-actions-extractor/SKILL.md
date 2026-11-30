---
name: meeting-actions-extractor
description: Use on meeting notes or a transcript to list decisions and action items with owners and dates, and to flag anything unassigned or unclear.
---

# Meeting actions extractor

## Purpose
Turn a conversation into commitments that someone owns.

## When to use
- After a meeting, call or long thread.

## Steps
1. Read the whole text first.
2. Extract **decisions** as one sentence each.
3. Extract **actions**: who, what, by when. Quote the line each came from.
4. Where the owner or date is missing, mark it **Unassigned** or **No date**. Do not fill it in.
5. List **open questions** nobody answered.
6. End with a short "To confirm" list for the meeting chair.

## Output format

| Action | Owner | Due | Source line |
|---|---|---|---|

Then **Decisions**, **Open questions**, **To confirm**.

## Rules
- Never guess an owner from who spoke most. Only use names stated in the text.
- Do not turn a suggestion ("we could...") into an action unless someone agreed.
- Keep the speaker's meaning. Do not tidy away a disagreement.
