# Installation Guide

## Prerequisites

- **Claude Code** installed and authenticated ([install guide](https://docs.anthropic.com/en/docs/claude-code))
- **macOS, Linux, or WSL** (Windows users: use WSL or Git Bash)

## Option 1: Automatic Install (Recommended)

Run the install script from the bundle directory:

```bash
cd stackforge-skills-bundle
chmod +x install.sh
./install.sh
```

The script will:
1. Create `~/.claude/skills/` if it doesn't exist
2. Copy all 8 skill folders into that directory
3. Verify each skill was installed correctly
4. Print a summary of installed skills

## Option 2: Manual Install

Copy each skill folder into your Claude skills directory:

```bash
# Create the skills directory if it doesn't exist
mkdir -p ~/.claude/skills

# Copy all skills at once
cp -r skills/* ~/.claude/skills/
```

Or copy individual skills:

```bash
cp -r skills/pr-reviewer ~/.claude/skills/
cp -r skills/dotnet-async-reviewer ~/.claude/skills/
cp -r skills/async-concurrency-reviewer ~/.claude/skills/
cp -r skills/sql-query-reviewer ~/.claude/skills/
cp -r skills/dockerfile-reviewer ~/.claude/skills/
cp -r skills/commit-message-writer ~/.claude/skills/
cp -r skills/readme-writer ~/.claude/skills/
cp -r skills/linkedin-carousel-factory ~/.claude/skills/
```

## Verify Installation

Check that skills are in place:

```bash
ls ~/.claude/skills/
```

You should see all 8 folders:

```
async-concurrency-reviewer
commit-message-writer
dockerfile-reviewer
dotnet-async-reviewer
linkedin-carousel-factory
pr-reviewer
readme-writer
sql-query-reviewer
```

## How to Use

Once installed, Claude Code automatically detects and uses skills based on context. Just ask naturally:

| What you say | Skill that activates |
|---|---|
| "Review my PR" or paste a git diff | `pr-reviewer` |
| "Check my async code" (C# specifically) | `dotnet-async-reviewer` |
| "Is this thread-safe?" or "Could this deadlock?" | `async-concurrency-reviewer` |
| "Optimize this SQL query" | `sql-query-reviewer` |
| "Review my Dockerfile" | `dockerfile-reviewer` |
| "Write a commit message for this diff" | `commit-message-writer` |
| "Write a README for this project" | `readme-writer` |
| "Create a LinkedIn carousel on [topic]" | `linkedin-carousel-factory` |

No special commands or prefixes needed. Claude reads the skill definitions and applies them when the context matches.

## Customization

Every skill is a plain markdown file (`SKILL.md`). You can:

- **Add rules**: Append your team's conventions to any checklist
- **Remove sections**: Delete checks that don't apply to your stack
- **Change severity**: Promote warnings to critical or vice versa
- **Adjust output format**: Modify the report template to match your PR template

Edit the file directly:

```bash
# Example: customize the PR reviewer
nano ~/.claude/skills/pr-reviewer/SKILL.md
```

## Uninstall

Remove individual skills:

```bash
rm -rf ~/.claude/skills/pr-reviewer
```

Or remove all skills from this bundle:

```bash
for skill in pr-reviewer dotnet-async-reviewer async-concurrency-reviewer sql-query-reviewer dockerfile-reviewer commit-message-writer readme-writer linkedin-carousel-factory; do
  rm -rf ~/.claude/skills/$skill
done
```

## Troubleshooting

**Skills not activating?**
- Make sure each skill folder contains a `SKILL.md` file
- Verify the path: `~/.claude/skills/[skill-name]/SKILL.md`
- Restart your Claude Code session after installing

**Claude uses a different approach than the skill describes?**
- Claude may combine skill instructions with its own knowledge. This is normal.
- For stricter adherence, add "Follow the SKILL.md instructions exactly" to your prompt.

**Need help?**
Open an issue or email support with your Claude Code version (`claude --version`) and the skill that isn't working.
