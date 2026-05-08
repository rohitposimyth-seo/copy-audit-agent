# 🔎 Copy Audit

> **Catch every wrong number, outdated claim, and typo on your live pages — in 30 seconds, without opening a single tab.**
>
> Copy Audit fetches your live page and its docs, cross-checks every verifiable claim (install counts, ratings, plan prices, feature counts, performance numbers), and gives you an exact fix for every issue. It never changes anything on your site without your explicit confirmation.

Built by POSIMYTH. MIT licensed. **v1.3.0**

---

## The problem

Marketing pages drift from the truth.

A new install milestone happens — the docs get updated, the homepage doesn't.
A plan price changes — the pricing page gets updated, the comparison page still shows the old number.
A typo lives on the hero of your top-traffic page for six months because nobody re-reads it.

Manually checking every number on every page against every doc takes hours per site. It rarely happens. Old claims stay live for months.

## What Copy Audit does

Run `/copy-audit https://yoursite.com/some-page/` and within 30 seconds you get back a report like this:

> *"3 issues found.*
> *Hero says '10K+ Users' but docs show '20K+ Users' (factual error).*
> *Compatibility section says 'Most WP Theme' — should be 'Most WP Themes' (grammar).*
> *Pricing table missing the new Studio plan that's on the docs page."*

Then it asks if you want to apply each fix. You confirm one by one. Done.

---

## Commands

| Command | What it does |
|---------|-------------|
| `/copy-audit [url]` | Audit one page against its auto-discovered docs |
| `/copy-audit [url] --docs [docs-url]` | Audit one page against a specified docs URL |
| `/copy-audit [url1] [url2] [url3]` | Audit multiple pages sequentially |

---

## What gets checked

### ❌ Factual errors
Numbers, feature names, plan structures, version numbers, compatibility claims that directly contradict the docs.

### ⏰ Outdated copy
Old install counts, deprecated feature names, old plan structures that are still on the page but updated everywhere else.

### ✏️ Spelling & grammar
Typos, broken sentences, grammatical issues, wrong capitalisation.

### 📋 Missing info
Key features or USPs that exist in the docs but are completely absent from the page.

---

## How it works

Copy Audit uses RankReady's `.md` endpoints (auto-installed on your sites) to fetch clean markdown content of any page — much leaner than scraping HTML. It compares the page against its docs, surfaces every claim that can be verified, and writes an exact-fix table you can confirm in seconds.

No external services. No copying URLs into separate tools. No clicking through 10 tabs. Just one command.

---

## Install (Recommended — works on any OS)

Open Claude Code in any project and paste this **entire block** into the chat:

```
Install the Copy Audit skill from https://github.com/rohitposimyth-seo/copy-audit-agent

Do this:
1. Create directory ~/.claude/skills/copy-audit/references/ (create parent dirs as needed)
2. Fetch https://raw.githubusercontent.com/rohitposimyth-seo/copy-audit-agent/main/.claude/skills/copy-audit/SKILL.md and write it to ~/.claude/skills/copy-audit/SKILL.md
3. Fetch https://raw.githubusercontent.com/rohitposimyth-seo/copy-audit-agent/main/.claude/skills/copy-audit/references/brand-docs-map.md and write it to ~/.claude/skills/copy-audit/references/brand-docs-map.md
4. Confirm the install by listing the files in ~/.claude/skills/copy-audit/
5. Tell me to quit Claude Code (Cmd+Q on Mac / Alt+F4 on Windows) and reopen it to load the skill
```

Claude does the install itself using its built-in file tools — no shell, no curl, no Git Bash needed. Works on Mac, Windows, Linux equally.

Quit Claude Code fully (**Cmd+Q** on Mac, **Alt+F4** on Windows) and reopen it after install.

Run `/copy-audit [any-product-url]` to test.

---

## Alternative install (technical users — Mac, Linux, or Git Bash)

If you have `curl` and `bash` available:

```
Install Copy Audit by running: curl -fsSL https://raw.githubusercontent.com/rohitposimyth-seo/copy-audit-agent/main/install.sh | bash
```

Paste into Claude Code, confirm, quit + reopen. Same result.

---

## Plugin requirement

Copy Audit relies on **RankReady v1.1.1-beta.1 or higher** running on the target WordPress site. RankReady provides the `.md` endpoints that Copy Audit reads from.

If you don't have RankReady installed, get it from [adityaarsharma/rankready](https://github.com/adityaarsharma/rankready). It's free.

If a `.md` fetch returns a homepage index instead of page content, you're on an older buggy version — update to v1.1.1-beta.1+.

---

## Customising for your brand

The skill ships pre-configured for POSIMYTH brands (nexterwp.com, theplusaddons.com, uichemy.com). To use it on different sites:

1. Edit `~/.claude/skills/copy-audit/references/brand-docs-map.md`
2. Add your domain + URL → docs URL pattern mappings
3. Add your domain to the **Brand Detection** table in `SKILL.md`

The skill auto-discovers the docs URL for any page. If no docs page exists for a URL, it falls back to spelling/grammar audit only.

---

## What Copy Audit will never do

- ❌ Apply any fix without your explicit per-fix confirmation
- ❌ Bulk-update multiple pages in a single action
- ❌ Change tone, meaning, or rewrite content — only fix what's factually wrong or misspelled
- ❌ Touch post slug, author, date, or any field other than content
- ❌ Send reports anywhere outside Claude Code — no Slack, no email, no upload

---

## Update

```
/copy-audit-update
```

(Or just re-run the install command — it overwrites the skill file.)

Your customisations to `references/brand-docs-map.md` are preserved during updates as long as you keep them in your local copy.

---

## Uninstall

```bash
rm -rf ~/.claude/skills/copy-audit
```

That's it. No config files, no orphan data.

---

## Credits

Built by POSIMYTH. MIT licensed. Contributions welcome.

> **Repo:** [github.com/rohitposimyth-seo/copy-audit-agent](https://github.com/rohitposimyth-seo/copy-audit-agent)
> **Issue tracker:** Report bugs or request features via GitHub Issues.
