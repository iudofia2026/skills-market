---
name: share-clean
description: Makes a clean copy of a file or folder before you send it to someone or put it online, and finds the private things you forgot were in there. Use for "clean this before I send it", "is this safe to share", "make this public", "remove my personal info", or before sending a project, notes or a zip.
---

# Share clean

Build a clean copy for one reader. The original is never touched.

## 1. Two questions
Ask only what you do not already know:
1. **Who gets it?** A friend, a teacher, a boss or the whole internet are four different answers. Once it is on the internet you cannot take it back, so be strictest there.
2. **What do they need it for?** Anything they do not need stays home. That one rule does most of the work.

## 2. Look before you copy
List every file, hidden ones too, and sort them. Show the person:
- **Goes:** they need it.
- **Goes after a fix:** useful, but something private is in it.
- **Stays home:** everything else. Always the `.git` folder (it remembers every old version, even things deleted long ago), `.env` and key files, chats, health and money pages, and pages about other people.

Do not open `.env` or key files to decide. The name is enough. Wait for a yes on the list.

## 3. Build the copy
Make a **new empty folder** next to the original, called `<name>-to-share`. If that name is taken, pick another one. Copy in only the files on the list, one by one. Never copy everything and then take things out, because that is how something gets missed.

Then fix the copies:
- Real people become made-up people: Laura, Halden, Corran, Penrose. Use the same made-up name every time.
- Home folder paths become `your-folder/`. Real addresses, account numbers and links become clear placeholders.
- Keep what makes it useful: steps, numbers, reasons, credit and license notes. Clean does not mean empty.

## 4. Run the scan on the COPY
Ask for the private words only they would know: names, employers, streets, project names. Put them one per line in a temporary file **outside** the copy. Then run:

```
sh "${CLAUDE_SKILL_DIR}/scan.sh" "<the copy>" "<the word file>"
```

It prints the file, the line and the kind of problem. It never prints what the line says. It finds emails, phone numbers, home folder paths, keys, their private words, and leftover `.git` or `.env` files. It says "could not check" for photos, PDFs, zips and other files it cannot read.

If it says NOT RUN, nothing was checked. Say that.

When you are done, tell them where the word file is and that they can delete it. It is a list of everything private.

## 5. Read it like a stranger
The scan only knows shapes and words. So read every file in the copy, start to end, and ask: **what does this tell me about the person who made it?** A line with no names in it can still give away an employer, an illness or a plan. Also look at file names, links, comments in code, and screenshots. Photos can hold the place they were taken.

Fix what you find in the copy. Run the scan again after the last change, not before it.

## 6. Tell them the truth
Never say "safe" or "clean". Say:

- **Found and fixed:** what kind of thing, and in which file.
- **Could not check:** each file, and what to look at by eye.
- **Left in on purpose:** such as their own name on a resume.
- **Stayed home:** the list, in case something useful is on it.
- **Where the copy is.** Ask them to open it once and look before they send it.

If a real password or key turned up, removing it from the copy is not enough. If anyone else could have seen the original, tell them to change that password now.

**This skill never sends, uploads or publishes.** The person does that.
