# skills-market

**Seven moves and four reviewers for Claude. You say a sentence, Claude does the whole thing properly.**

New here? Start with [you.md](https://github.com/iudofia2026/you.md) first. It takes about ten minutes and gives Claude a folder to remember you by. Then come back for these.

## Add them

**In the Claude app:** Plugins (or Customize, then Plugins) → Add → Add marketplace → type `iudofia2026/skills-market` → pick **starter** → Add. Then open a new chat.

**In the terminal:** `claude plugin install starter --marketplace iudofia2026/skills-market`. If it complains about git, run `xcode-select --install`, let it finish, and try again.

## The seven

| Say | What happens |
|---|---|
| "Grill me on this" | One sharp question at a time until your idea holds up. Start with this one |
| "Save this" | Notes, papers, lifts, meals, decisions. Each goes to the right place, with the date. Ask for a chart when you have a few |
| "Wrap up" | Writes down what got done and what's next, so tomorrow's chat picks up from there |
| "Plan it, then wait for my go" | A numbered plan. A step gets ticked only after Claude proves it works |
| "Explain it simply" | Plain words. For math and science it turns strict, and makes you actually learn it |
| "Get me a council on this" | The four reviewers below argue about it, and you get one answer |
| "Clean this before I send it" | Makes a clean copy and finds the private stuff you forgot was in there |

You can also type `/` and pick one, like `/starter:grill-me`.

## The four reviewers

The council calls all of them. You can also ask for just one, which is quicker and uses less of your plan.

| Say | They ask |
|---|---|
| "Ask the lazy architect" | What can we leave out? |
| "Ask QA" | Does it really work, and can we undo it? |
| "Ask the red team" | How does this go wrong? |
| "Ask product" | Will anyone care? |

They're good at more than code. Try one on an essay, a budget or a trip.

## Try this first

Open a new chat and paste this, with your own idea in it:

> Grill me on this: I want to make an app that tells my friends when I'm free to work out.

## What they can touch

- Everything here is plain text you can read, plus one small script that looks for private stuff. Nothing runs by itself when you add it.
- None of them push, publish or send anything, and none are made to delete your files. The reviewers can only read.
- "Save" and "Wrap up" write in your own notes folder. If they can't tell which folder is yours, they ask.
- The council uses more of your plan than a normal question. It tells you, and waits for a yes.

## Updates, changes, and taking them off

- **Updates don't arrive by themselves.** When I tell you there's something new, in the app go to Plugins and press Check for updates. In the terminal run `claude plugin marketplace update skills-market`, then `claude plugin update starter@skills-market`, and restart Claude.
- **Want one to work differently?** Write it in the `CLAUDE.md` in your own folder, like "when you save lifts, use kilos". Don't edit the skill itself, because an update would replace your change.
- **Done with them?** Remove starter in Plugins, or run `claude plugin uninstall starter@skills-market`. Your folder and your notes stay exactly as they are.

More are coming: work logs, a full close-out, and an away mode.

If one of these does something dumb, tell me what you said and what it did, and I'll fix it.

[Isiah Udofia](https://www.isiahudofia.com)

*Free to use, change and share, for anything ([license](LICENSE)). "Grill me" is built on [Matt Pocock's work](https://github.com/mattpocock/skills), under its [MIT license](skills/grill-me/LICENSE.txt).*
