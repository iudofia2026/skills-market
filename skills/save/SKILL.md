---
name: save
description: Files anything you say into your private notes folder, with the date - notes, lifts, runs, meals, study hours, papers, decisions, project pages - and turns the numbers into a chart. Use for "save this", "log my lift", "I ate", "I ran", "remember this", "I decided", "note this paper", "show me my progress", "chart it".
---

# Save

The person talks. You file it. They should never have to think about folders.

## Check the folder first
If this folder has no `about-me.md`, and its `CLAUDE.md` does not say it is my private notes folder, stop and ask which folder. If you cannot write files here, say so. Never claim it was saved.

This skill works in every folder, so without that check a private note could land in shared code.

## Where it goes
Their own `CLAUDE.md` wins. If it names other places, use those. If not:

| They say | It goes in |
|---|---|
| Something to remember, something that happened | `notes/YYYY-MM-DD.md` |
| Anything they will count or repeat: lifts, runs, meals, hours, applications | `logs/<name>.md`, one file per thing |
| "I decided", "let's go with" | `decisions.md`: date, what, why |
| A paper, article or book | `papers/<author-short-title>.md` |
| News about a project | `projects/<name>.md` |
| "I'm working on something new" | "Right now" in `about-me.md` |

One message can hold several things. "Ran 3 miles, and I'm dropping the Tuesday class" is a log line and a decision. Save both. Make a file or folder only when it is needed, and look for one that already fits before you make another.

## How to save
1. **Look at the file first.** Add to it. Never start it over and never drop a line.
2. **Use the real date.** "Yesterday" means yesterday's date. If you are not sure which day, ask.
3. **Keep their words.** Fix spelling, not meaning. Ask a question only if the line would be useless without the answer.
4. **Read the file again** and check that the line is there. Only then say it is saved.

**Logs** are tables, so they can become charts. The first entry sets the columns. Add new rows at the bottom, one row per exercise or meal, with the date on every row and the unit in the column name:

```
| Date | Lift | Weight (lb) | Sets | Reps | Note |
|---|---|---|---|---|---|
| 2026-03-02 | Bench | 135 | 3 | 5 | felt easy |
```

If they did not give a unit, use the one already in the file. If there is none, pick the likely one and say so. If you estimate, such as the protein in a meal, write "about" and tell them it is a guess.

**Papers:** the link, one line on what it found, "why it matters to me" in their words, and what to check next. Never make up an author, a year or a result. If you only saw the summary, write that down.

**Decisions:** if a new one replaces an old one, leave the old line, add "replaced on <date>" to it, and add the new one.

## What to say back
Two lines. What you saved and where. Then, if older rows make it possible, **one true thing they would like to know**:

> Saved to `logs/lifts.md`. Bench 135, 3 sets of 5.
> That is 10 pounds up from February 9.

Only say what the file shows. If there is nothing to compare yet, stop after line one.

## "Show me my progress"
1. Read the log and answer in one sentence first: up, down or flat, and by how much.
2. For a chart, write one web page, `charts/<name>.html`, with the drawing inside it (plain SVG, nothing loaded from the internet). Clear title, dates along the bottom, units on the side, the latest number labeled.
3. Tell them to double-click it. If rows are missing or unclear, say which ones you left out. Fewer than three points is not a trend, so say that.

## Keep it private
- The first time they save something about health, money or another person, say once: "This is private. Keep this folder private."
- Never save a password, a key, a card number or an ID number. Say why, and suggest a password manager.
- Never send any of this anywhere.
