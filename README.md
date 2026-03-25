# Senior .NET Code Review Toolkit — 8 AI-Powered Claude Skills

**Stop wasting hours on manual code review.** These 8 Claude skills catch async anti-patterns, SQL N+1 queries, Dockerfile misconfigurations, and 50+ other issues automatically — the same bugs that slip through PRs and cost you weekends in production.

**Price: $49 one-time** | No subscription. No seat fees. Works forever.

### [>> Buy Now ($49) <<](https://buy.stripe.com/7sYaEX8eSfOHfAw5x57kc00)

After purchase, you'll receive a download link. Run the installer:

---

## The Problem

You already know the pattern. A PR looks fine. Three reviewers approve it. Then Friday at 5pm, production goes down because someone called `.Result` inside an async controller, or a SQL query without a WHERE clause scanned 4 million rows, or a Dockerfile shipped with root access and no health check.

Manual code review catches maybe 60% of these issues. The rest depend on who's reviewing and whether they've had enough coffee.

**These skills catch the other 40%.** Every time. No coffee required.

---

## What's Included

### 1. PR Reviewer (`pr-reviewer`)
Comprehensive pull request review across any language. Finds logic bugs, missing tests, security holes, breaking API changes, and naming problems. Returns a structured report: block-merge issues first, then warnings, then style suggestions. Supports specialized checklists for Python, JS/TS, C#, Go, Rust, Java/Kotlin, and SQL migrations.

### 2. .NET Async/Await Reviewer (`dotnet-async-reviewer`)
Targets .NET 8+ async patterns specifically. Catches `async void`, `.Result`/`.Wait()` deadlocks, missing `CancellationToken`, incorrect `ConfigureAwait` usage, `Task.Run` anti-patterns, `await` inside loops, and improper async locking. The reviewer that prevents the deadlock you'll otherwise find at 2am.

### 3. Async & Concurrency Reviewer (`async-concurrency-reviewer`)
Multi-language async and concurrency review (Python, JS/TS, C#, Go, Rust, Java/Kotlin). Finds deadlocks, race conditions, missing cancellation, blocking calls in async contexts, goroutine leaks, unhandled promise rejections, and misused synchronization primitives. Language-specific checklists for each runtime.

### 4. SQL Query Reviewer (`sql-query-reviewer`)
Reviews SQL across PostgreSQL, MySQL, SQLite, SQL Server, Oracle, BigQuery, and Snowflake. Catches N+1 patterns, missing indexes, injection risks, cartesian joins, implicit type casts, `NULL` comparison bugs, unbounded result sets, and `SELECT *` in hot paths. Returns optimized rewrites with index recommendations.

### 5. Dockerfile Reviewer (`dockerfile-reviewer`)
Audits Dockerfiles and docker-compose files for security vulnerabilities, oversized images, and build inefficiencies. Finds containers running as root, secrets baked into layers, unpinned base images, busted build caches, missing health checks, and single-stage builds shipping compilers to production. Includes corrected examples.

### 6. Commit Message Writer (`commit-message-writer`)
Generates Conventional Commit messages from a git diff, code snippet, or plain description. Also produces PR titles and 3-bullet PR summaries. Supports Conventional Commits 1.0, Angular format, GitHub squash-merge style, and plain descriptive. No more staring at the commit message box for 5 minutes.

### 7. README Writer (`readme-writer`)
Generates production-quality README.md files from code, descriptions, or bad existing READMEs. Adapts structure to project type: library, CLI, web app, REST API, or data pipeline. No filler phrases, no "powerful and robust" marketing copy — just the README a maintainer would actually want to read.

### 8. LinkedIn Carousel Factory (`linkedin-carousel-factory`)
Generates complete 10-slide LinkedIn carousel JSON for .NET developers. Hook-driven structure (pattern interrupt opener, one-idea-per-slide content, before/after comparison, specific CTA). Code snippets are .NET 8+ and syntactically correct. Ready for design tooling or manual slide creation.

---

## How It Works

Claude Skills are markdown instruction files that extend Claude's capabilities. When you add a skill to `~/.claude/skills/`, Claude Code automatically loads it and uses it when relevant tasks come up.

No plugins. No extensions. No API keys. Just drop the folders in and Claude gets better at code review.

---

## Quick Install

```bash
# One command — copies all 8 skills to your Claude skills directory
chmod +x install.sh && ./install.sh
```

Or manually: copy the `skills/` folders into `~/.claude/skills/`.

See [INSTALL.md](INSTALL.md) for detailed instructions.

---

## Who This Is For

- **Senior .NET developers** who review 5+ PRs a week and want a second pair of eyes that never gets tired
- **Tech leads** who want consistent review quality across the team, not "it depends on who reviewed it"
- **Solo developers** who don't have a team to review their code but still want production-grade feedback
- **Teams adopting Claude Code** who want practical, high-value skills on day one — not toy demos

---

## What You Get vs. What You'd Build

| | DIY | This Toolkit |
|---|---|---|
| Time to build | 20-40 hours of prompt engineering | 0 hours — ready now |
| Patterns covered | Whatever you remember to add | 50+ patterns across 7 languages |
| SQL dialect support | Maybe your primary DB | PostgreSQL, MySQL, SQLite, SQL Server, Oracle, BigQuery, Snowflake |
| Async coverage | C# only | C#, Python, JS/TS, Go, Rust, Java, Kotlin |
| Structured output | Maybe | Every skill returns consistent, actionable reports |
| Updates | You maintain it | Future updates included |

---

## FAQ

**Do I need Claude Pro or Claude Code?**
These skills work with Claude Code (Anthropic's CLI). You need an active Claude Code subscription or API access.

**What Claude models do these work with?**
Any model Claude Code supports — Sonnet, Opus, Haiku. The skills are model-agnostic markdown instructions.

**Can I modify the skills?**
Yes. They're plain markdown files. Edit them however you want — add rules, remove sections, adapt to your team's conventions.

**Do I get updates?**
Yes. Future skill updates and new skills added to the bundle are included at no extra cost.

**What if it doesn't work for me?**
Email us within 30 days for a full refund. No questions asked.

---

## File Structure

```
stackforge-skills-bundle/
  README.md              ← You're reading this
  INSTALL.md             ← Step-by-step installation guide
  install.sh             ← One-command installer script
  skills/
    pr-reviewer/
      SKILL.md
    dotnet-async-reviewer/
      SKILL.md
    async-concurrency-reviewer/
      SKILL.md
    sql-query-reviewer/
      SKILL.md
    dockerfile-reviewer/
      SKILL.md
    commit-message-writer/
      SKILL.md
    readme-writer/
      SKILL.md
    linkedin-carousel-factory/
      SKILL.md
```

---

## Support

Questions? Issues? Email support@simmerfy.com or open a GitHub issue.

---

## License

Personal and team use. Do not redistribute or resell. One purchase covers unlimited machines for the buyer and their immediate team.

---

**Built by StackForge — AI-powered developer tools that actually work.**
