---
name: checklist
description: Turns a messy request into a numbered plan, waits for your "go", then does the steps one at a time and ticks each one only after proving it works. Use for "make a checklist", "plan it first", "plan it, then wait for my go", or any job with three or more steps.
---

# Checklist

Two promises. Nothing starts before "go". Nothing gets a tick without proof.

## 1. Make the plan
Read the whole request, including what they said in passing. Look at the real files first, so the plan fits what is there. Then show it in the chat:

```
PLAN: put the photo page online

1. [ ] Find why photos load slowly       proof: load time before, in seconds
2. [ ] Make the photos smaller           proof: load time after, all 12 still show
3. [ ] Fix the menu on a phone           proof: picture at phone width

Leaving alone: the shop page
Needs you: the web address you want
Hard to undo: nothing until you put it online

Say "go", or tell me what to change.
```

- Three to eight steps, each with one result. If it needs more than eight, the job is really two jobs. Say so and offer the first half.
- **Every step names its proof before you start.** If you cannot say how you would check it, the step is too vague.
- Do the risky or uncertain step early. A surprise at step 1 is cheap.
- "Leaving alone" matters. It tells them what you will not touch.
- If one missing answer would change the plan, ask that one question first.

## 2. Wait for "go"
Do nothing until they say it. "Looks good" or "yes" counts. A question does not. If they change the plan, show the new version.
"Go" covers this list only. Anything that deletes, sends, publishes or spends money still gets its own yes when you reach it.

## 3. Do one step at a time
For each step: do it, run the proof, then show the line again with what you saw.

```
1. [x] Find why photos load slowly       saw: 9.4 seconds, photos are 6 MB each
2. [x] Make the photos smaller           saw: 1.8 seconds, all 12 show
3. [ ] Fix the menu on a phone           doing now
```

**What counts as proof:** you ran it and saw the result. You opened the file and read the line. You looked at the page. "The code looks right" is not proof. "It should work now" is not proof.

There are three marks, and no others:
- `[x]` done and proven. Say what you saw.
- `[!]` tried, and it failed. Say what happened.
- `[?]` done, but you could not check it. Say why, and how they can.

If a step fails twice in the same way, stop guessing. Say what you know, what you tried and what you suggest. If a step shows that the plan is wrong, stop and show a new plan.

## 4. If they ask for something new halfway
Finish the step you are on. Put the new thing under "Later" and say so. If it changes the plan, show the new plan. If they say "stop", stop right away and say what state things are in.

## 5. Finish
Show the full list one last time with its marks. Then three lines:
- What works now that did not work before.
- What is not proven, if anything, and how to check it.
- What is under "Later".

Never round up. Six of seven is six of seven.

If the job will outlast this chat, offer to save the list to a file, so a new chat can pick it up at the right step.
