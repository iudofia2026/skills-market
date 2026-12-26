#!/bin/bash
# Checks that the skills install, and that nothing in them can hurt a Mac.
# Run it with: bash check.sh        It only writes in a temporary folder.
set -u
repo=$(cd "${1:-$(dirname "$0")}" && pwd)
tmp=$(mktemp -d); bad=0
export CLAUDE_CONFIG_DIR="$tmp/claude"; mkdir "$CLAUDE_CONFIG_DIR"   # never touches your real Claude setup
check() { if eval "$2"; then echo "PASS  $1"; else echo "FAIL  $1"; bad=1; fi; }
cd "$repo" || exit 1
shipped() { find . -type f -not -path './.git/*' -not -path './.github/*' -not -name check.sh; }
scan() { shipped | tr '\n' '\0' | xargs -0 grep -nIE "$1"; }        # prints the lines it finds
name() { sed -n 's/^name: *//p' "$1" | head -1 | tr -d "\"'"; }

# 1. Every skill and helper is named after its file, so Claude can find it.
misnamed() {
  for f in skills/*/SKILL.md; do [ "$(name "$f")" = "$(basename "$(dirname "$f")")" ] || echo "$f"; done
  for f in agents/*.md; do [ ! -e "$f" ] || [ "$(name "$f")" = "$(basename "$f" .md)" ] || echo "$f"; done
  for d in skills/*; do [ -f "$d/SKILL.md" ] || echo "$d has no SKILL.md"; done
}
check "every skill is where Claude looks" '[ -z "$(misnamed | tee /dev/stderr)" ]'

# 2. A real install into an empty Claude setup, then a real uninstall.
#    "validate" alone is not enough: it can pass on a repo that will not install.
want=$(ls skills | wc -l | tr -d ' ')
count() { claude plugin details starter 2>/dev/null | sed -n 's/.*Skills (\([0-9]*\)).*/\1/p' | head -1; }
check "the plugin files are valid" 'claude plugin validate . >/dev/null 2>&1'
check "it installs" 'claude plugin install starter --marketplace "$repo" >/dev/null 2>&1'
check "all $want skills arrive" '[ "$(count)" = "$want" ]'
check "it uninstalls" 'claude plugin uninstall starter >/dev/null 2>&1 && ! claude plugin list | grep -q starter@'
check "no version number, so updates arrive" '[ -f .claude-plugin/plugin.json ] && ! grep -q "\"version\"" .claude-plugin/*.json'

# 3. "Save this" must not write private notes into the wrong folder.
rule='has no `about-me.md`, and its `CLAUDE.md` does not say it is my private notes folder, stop and ask which folder'
check "save and wrap-up ask before using a strange folder" 'grep -qF "$rule" skills/save/SKILL.md && grep -qF "$rule" skills/wrap-up/SKILL.md'

# 4. Nothing here deletes, publishes, runs by itself, or carries private things.
risky='rm -r|git add (-A|\.)|git push|push --force|reset --hard|git clean|sudo |--no-verify|skip-permissions'
open='^allowed-tools:.*Bash([^(]|$)|^ *- Bash *$|^hooks:|!`'
private=$'\xe2\x80\x94|/Users/[a-z]|[A-Za-z0-9._-]+@[A-Za-z0-9-]+\.(com|edu|org|net)'
check "no command deletes or publishes" '! scan "$risky"'
check "no skill can run any command it likes" '! scan "$open" && [ ! -e hooks ] && [ ! -e .mcp.json ]'
check "no emails, home paths or long dashes" '! scan "$private"'
check "no pictures or Mac junk files" '[ -z "$(shipped | grep -iE "DS_Store|\.(png|jpe?g|gif|pdf|zip)$" | tee /dev/stderr)" ]'
check "no secrets (needs gitleaks)" 'gitleaks dir . --no-banner --redact >/dev/null 2>&1'
exit $bad
