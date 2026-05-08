# 🔎 Copy Audit

> **Catch every wrong number, outdated claim, and typo on your live pages — in 30 seconds, without opening a single tab.**

A Claude Code skill that fetches your live page and its docs, cross-checks every verifiable claim (install counts, ratings, plan prices, feature counts, performance numbers), and gives you an exact fix for every issue. Never changes anything on your site without explicit confirmation.

Built by POSIMYTH. MIT licensed. **v1.3.1**

---

## Install (3 steps, ~30 seconds)

### 🟢 Method 1 — Easiest (just download)

1. **Download** [`copy-audit.zip`](https://github.com/rohitposimyth-seo/copy-audit-agent/raw/main/copy-audit.zip) — direct link, ~5KB
2. **Extract** it. You'll get a `copy-audit` folder. Move that folder to:
   - **Mac/Linux:** `~/.claude/skills/`
   - **Windows:** `C:\Users\<YourName>\.claude\skills\`
3. **Restart Claude Code** (Cmd+Q on Mac, Alt+F4 on Windows, then reopen)

That's it. Test with: `/copy-audit https://nexterwp.com/pricing/`

---

### 🟡 Method 2 — Tell Claude to install it

Open Claude Code and paste this **single line** into the chat:

```
Install copy-audit skill from https://github.com/rohitposimyth-seo/copy-audit-agent — copy the .claude/skills/copy-audit/ folder to ~/.claude/skills/copy-audit/
```

Approve when Claude asks. Restart Claude Code. Done.

---

### 🔧 Method 3 — Terminal (technical users)

```bash
curl -fsSL https://raw.githubusercontent.com/rohitposimyth-seo/copy-audit-agent/main/install.sh | bash
```

Restart Claude Code. Done.

---

## How to use

```
/copy-audit https://nexterwp.com/pricing/
/copy-audit https://theplusaddons.com/pricing/ --docs https://theplusaddons.com/docs/pricing/
/copy-audit https://uichemy.com/figma-to-wordpress/ https://uichemy.com/figma-to-elementor/
```

Claude will:
1. Fetch the page and its docs
2. Cross-check every verifiable claim
3. Show you a report with factual errors, outdated copy, typos, and missing info
4. Ask before applying any fix

---

## What gets checked

- **❌ Factual errors** — wrong numbers, feature names, prices, plan structures, version numbers, compatibility claims
- **⏰ Outdated copy** — old install counts, deprecated features, old plan structures
- **✏️ Spelling & grammar** — typos, broken sentences, capitalisation
- **📋 Missing info** — key features or USPs in the docs that are absent from the page

---

## Requirements

- **Claude Code** installed
- **RankReady v1.1.1-beta.1+** running on the WordPress site you're auditing — this provides the `.md` endpoints. Get it: [adityaarsharma/rankready](https://github.com/adityaarsharma/rankready)

If a `.md` fetch returns the homepage index instead of page content, you're on an older buggy version of RankReady — update to v1.1.1-beta.1 or higher.

---

## Customising for your brand

The skill ships pre-configured for POSIMYTH brands (nexterwp.com, theplusaddons.com, uichemy.com). To use it on different sites:

1. Edit `~/.claude/skills/copy-audit/references/brand-docs-map.md`
2. Add your domain + URL → docs URL pattern mappings
3. Add your domain to the **Brand Detection** table in `SKILL.md`

---

## What Copy Audit will never do

- ❌ Apply any fix without your explicit per-fix confirmation
- ❌ Bulk-update multiple pages in a single action
- ❌ Change tone, meaning, or rewrite content — only fixes what's factually wrong or misspelled
- ❌ Touch post slug, author, date, or any field other than content
- ❌ Send reports anywhere outside Claude Code — no Slack, no email, no upload

---

## Update

Re-run any of the install methods above. Your customisations to `brand-docs-map.md` are preserved as long as you don't overwrite that specific file.

---

## Uninstall

```bash
rm -rf ~/.claude/skills/copy-audit
```

Or just delete the `copy-audit` folder from your `.claude/skills/` directory. No config, no orphan data.

---

## Credits

Built by POSIMYTH. MIT licensed.

> **Repo:** [github.com/rohitposimyth-seo/copy-audit-agent](https://github.com/rohitposimyth-seo/copy-audit-agent)
