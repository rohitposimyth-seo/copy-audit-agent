# 🔎 Copy Audit

> **Catch every wrong number, outdated claim, and typo on your live pages — in 30 seconds, without opening a single tab.**

A Claude Code skill that fetches your live page and its docs, cross-checks every verifiable claim (install counts, ratings, plan prices, feature counts, performance numbers), and gives you an exact fix for every issue. Never changes anything on your site without explicit confirmation.

Works on **Mac, Windows, and Linux**. Built by POSIMYTH. MIT licensed. **v1.3.1**

---

## Install

Pick whichever method feels easiest. **All three work on Mac, Windows, and Linux.**

### 🟢 Method 1 — Tell Claude to install it (recommended for everyone)

This is the simplest method because Claude handles all the OS-specific path stuff for you.

1. **Open Claude Code** in any project
2. **Paste this single line** into the chat:

   ```
   Install copy-audit skill from https://github.com/rohitposimyth-seo/copy-audit-agent — copy the .claude/skills/copy-audit/ folder to ~/.claude/skills/copy-audit/
   ```

3. **Approve** when Claude asks (it'll show what it's writing)
4. **Quit Claude Code completely:**
   - **Mac:** `Cmd + Q`
   - **Windows:** `Alt + F4` (or right-click taskbar icon → Quit)
5. **Reopen** Claude Code

That's it. Test with: `/copy-audit https://nexterwp.com/pricing/`

---

### 🟡 Method 2 — Manual ZIP install (no Claude Code commands needed)

If you prefer drag-and-drop:

1. **Download:** [copy-audit.zip](https://github.com/rohitposimyth-seo/copy-audit-agent/raw/main/copy-audit.zip) (~5KB)
2. **Extract** the zip — you'll get a folder called `copy-audit`
3. **Move the `copy-audit` folder** to your Claude skills directory:

   <details>
   <summary><b>📁 How to find the Claude skills folder on Windows</b></summary>

   1. Press `Win + R`, type `%USERPROFILE%\.claude\skills` and hit Enter
   2. If the folder doesn't exist, create it: navigate to `C:\Users\<YourUsername>\` in File Explorer, then create the missing folders manually (`.claude`, then `skills` inside it)
   3. Drop the extracted `copy-audit` folder inside `skills`
   4. Final path should look like: `C:\Users\YourName\.claude\skills\copy-audit\SKILL.md`

   **Tip:** If you can't see the `.claude` folder, enable "Show hidden items" in File Explorer's View menu.
   </details>

   <details>
   <summary><b>📁 How to find the Claude skills folder on Mac</b></summary>

   1. Open Finder
   2. Press `Cmd + Shift + G`
   3. Type `~/.claude/skills` and hit Enter
   4. If the folder doesn't exist, create it: open Terminal and run `mkdir -p ~/.claude/skills`
   5. Drop the extracted `copy-audit` folder inside `skills`
   6. Final path should look like: `/Users/YourName/.claude/skills/copy-audit/SKILL.md`

   **Tip:** If you can't see hidden folders in Finder, press `Cmd + Shift + .` to toggle hidden items.
   </details>

   <details>
   <summary><b>📁 How to find the Claude skills folder on Linux</b></summary>

   ```bash
   mkdir -p ~/.claude/skills
   ```

   Then move the extracted `copy-audit` folder into `~/.claude/skills/`.
   </details>

4. **Restart Claude Code** (quit fully, then reopen)

Test with: `/copy-audit https://nexterwp.com/pricing/`

---

### 🔧 Method 3 — Terminal one-liner (technical users)

**Mac / Linux / Git Bash on Windows:**

```bash
curl -fsSL https://raw.githubusercontent.com/rohitposimyth-seo/copy-audit-agent/main/install.sh | bash
```

**Windows PowerShell (no Git Bash needed):**

```powershell
iwr -useb https://raw.githubusercontent.com/rohitposimyth-seo/copy-audit-agent/main/install.ps1 | iex
```

Restart Claude Code after install. Done.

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

## Troubleshooting

### "Claude says skill not found after install"

Make sure you fully quit Claude Code and reopened it — skills only load on startup. **Cmd+Q** on Mac, **Alt+F4** on Windows.

### "I can't find the .claude folder"

It's hidden because it starts with a dot. See the "How to find the Claude skills folder" sections above for your OS.

### "/copy-audit returns the homepage instead of page content"

The RankReady plugin on the target site is below v1.1.1-beta.1 (older buggy version). Update RankReady on that site.

### "curl: command not found" (Windows)

You're using CMD or PowerShell. Switch to Git Bash, or use Method 1 or Method 2 instead.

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

Delete the `copy-audit` folder from your `.claude/skills/` directory. No config, no orphan data.

```bash
# Mac/Linux:
rm -rf ~/.claude/skills/copy-audit

# Windows (PowerShell):
Remove-Item -Recurse -Force "$env:USERPROFILE\.claude\skills\copy-audit"
```

---

## Credits

Built by POSIMYTH. MIT licensed.

> **Repo:** [github.com/rohitposimyth-seo/copy-audit-agent](https://github.com/rohitposimyth-seo/copy-audit-agent)
