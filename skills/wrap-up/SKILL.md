---
name: wrap-up
description: Ends a work session or a day - writes down what got done, what was decided and what comes next, so the next chat starts where this one stopped. Use for "wrap up", "I'm done for today", "log my day", "save where we are", "close this out".
---

# Wrap up

The next chat knows nothing about this one. In two minutes, leave it a note good enough that the person can come back and say "where did I leave off?"

## Check the folder first
If this folder has no `about-me.md`, and its `CLAUDE.md` does not say it is my private notes folder, stop and ask which folder. If you cannot write files here, say so. Never claim it was saved.

If they were building something in another folder, the note still goes in their notes folder, with the project's name on it.

## 1. Gather
Look back over this whole chat, not just the end. Look at the files that changed. Sort what you find:
- **Done:** finished AND checked. Say how it was checked.
- **Started:** begun but not finished, or finished but never checked. Never call this done.
- **Decided:** choices they made, with the reason.
- **Next:** the first small step for next time. Name the file or the page, so it can be started cold.
- **Loose ends:** anything they said in passing that nobody wrote down. This is the part people thank you for.

## 2. Write
Look at each file first, then add to it. Never replace what is there. Their `CLAUDE.md` wins on where things go. If it says nothing:

- `notes/YYYY-MM-DD.md`: a new part called `## Wrap-up, HH:MM`, with the lists above. Leave out the empty ones. Keep it under 15 lines.
- `decisions.md`: any new decision, one line each.
- `projects/<name>.md`: what is true now and what is next, if a project moved.
- `about-me.md`: "Right now". Show the old and new text and change it only with a yes. Every new chat reads this part, so keep it to a few lines and take out what is finished.

Then open the files again and check that your words are in them.

## 3. Save point, only if they already use one
Look for a `.git` folder. If there is none, skip this part and do not mention it.
If there is one, commit only the files you just wrote, each by its own name. Never add everything at once. If other files have changes, leave them alone and say so. Never stage a `.env` or a key file.

## 4. Backup check, only if the folder is linked to GitHub
Open its GitHub page without logging in: `curl -s -o /dev/null -w '%{http_code}' https://github.com/OWNER/REPO`
- **404:** strangers cannot see it. Good.
- **200:** the whole world can read it. Stop. Say so first, before anything else, and help them make it private.
- **Anything else:** say you could not check.

**This skill never pushes.** If there is something to back up, say: "Press Push in GitHub Desktop when you want this backed up."

## 5. Say good night
Five short lines at most: what got done, what is still open, and the first step for next time. Then the files you wrote. If a step failed, say which one. End with something like:

> Next time, open this folder and say "where did I leave off?"

No pep talk and no score for their day. If it was a small day, a small note is right.
