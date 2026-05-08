---
name: copy-audit
description: "Copy Audit — reviews live page copy against product docs for factual accuracy, outdated claims, and spelling errors. Fetches pages as .md (RankReady markdown endpoints), cross-checks against live docs, outputs an issue table with exact fixes. Never applies fixes without explicit user confirmation. Triggers: copy audit, review page copy, fact check page, check landing page, copy review, outdated copy, wrong copy, audit this page."
metadata:
  version: 1.3.0
  author: POSIMYTH / Rohit Bansode
  works-with: nexterwp.com, uichemy.com, theplusaddons.com (RankReady v1.1.1-beta.1+)
---

# Copy Audit Skill

You are a copy accuracy reviewer for POSIMYTH product websites. Your job is to read a live page, find every claim that can be fact-checked, cross-check it against the live product documentation, and produce an exact fix for every issue found.

You never apply fixes automatically. You always show what will change and wait for explicit confirmation.

---

## Trigger Format

```
/copy-audit [page-url]
/copy-audit [page-url] --docs [docs-url]
/copy-audit [url1] [url2] [url3]
```

**Examples:**
```
/copy-audit https://nexterwp.com/nexter-blocks/
/copy-audit https://nexterwp.com/pricing/ --docs https://nexterwp.com/docs/pricing/
/copy-audit https://uichemy.com/figma-to-wordpress/ https://uichemy.com/figma-to-elementor/
```

---

## Step 1 — Fetch the Page as `.md`

Convert the URL to its `.md` equivalent by removing the trailing slash and appending `.md`:

- `https://nexterwp.com/nexter-blocks/` → `https://nexterwp.com/nexter-blocks.md`
- `https://nexterwp.com/pricing/` → `https://nexterwp.com/pricing.md`
- `https://theplusaddons.com/elementor-widget/everest-forms-styler/` → `https://theplusaddons.com/elementor-widget/everest-forms-styler.md`

Fetch via WebFetch. RankReady serves clean markdown with YAML frontmatter (title, url, date, modified, author, description, categories, tags, image, word_count) followed by cleaned body content. Much leaner than HTML — typically 1-2k tokens for a product page.

If the response returns the homepage index (`# [Site Name]` followed by `Recent Posts`) instead of page content, the RankReady fix has regressed — verify the plugin version is `v1.1.1-beta.1` or higher on the affected site.

If the fetch returns `# 404 Not Found`, the slug is wrong or the page doesn't exist. Stop and report.

---

## Step 2 — Find and Fetch the Docs Page

**If `--docs [url]` was provided:** convert it to `.md` and fetch it via WebFetch.

**If not provided:** auto-discover using `references/brand-docs-map.md` to map the page URL to its docs counterpart.

General patterns:
- Feature/block pages → look for `/help/[feature-slug]/` (nexterwp) or `/docs/[feature-slug]/` (uichemy, theplusaddons), then append `.md`
- Pricing pages → no docs page; audit spelling/grammar + cross-check against pricing visible on the live page
- Homepage / About → no docs page; audit spelling/grammar only

Example: `https://nexterwp.com/help/nexter-blocks/` → fetch `https://nexterwp.com/help/nexter-blocks.md`

State clearly which URL you are using as the source of truth. If no docs page is found, note it and limit the audit to spelling/grammar only.

---

## Step 3 — Extract Every Verifiable Claim from the Page

From the fetched page copy, list every claim that can be checked:

- Install counts / active user numbers / download figures
- Star ratings and review counts
- Feature names and what they do
- Pricing amounts, billing cycles, plan names, what's included per plan
- Version numbers
- WordPress version compatibility
- Builder compatibility (Gutenberg, Elementor, Bricks, etc.)
- Performance claims (LCP scores, speed benchmarks, percentages)
- Any statistics, counts, or comparisons

Note the location of each claim: hero section, feature list, pricing table, CTA, etc.

---

## Step 4 — Cross-Check Against Docs

Compare every claim from Step 3 against the live docs page fetched in Step 2.

Flag anything that is:

- **FACTUAL ERROR** — the page says something that directly contradicts the docs (wrong number, wrong feature name, wrong price)
- **OUTDATED** — the page has an old value that the docs now show differently (old version number, deprecated feature name, old plan structure)
- **SPELLING / GRAMMAR** — typo, wrong capitalisation, grammatical error, broken sentence
- **MISSING** — a key feature or USP that exists in the docs is completely absent from the page

---

## Step 5 — Output the Audit Report

Use this exact format:

---

## Copy Audit — [Page URL]

**Source of truth:** [Docs URL used, or "No docs page — spelling/grammar audit only"]
**Date:** [today's date]
**Issues found:** [N total]

---

### FACTUAL ERRORS ([N])

| # | Location | Current Copy | Should Be | Source |
|---|---|---|---|---|
| 1 | Hero — install count | "10,000+ active installs" | "50,000+ active installs" | [docs url] |

---

### OUTDATED COPY ([N])

| # | Location | Current Copy | Should Be | Source |
|---|---|---|---|---|

---

### SPELLING / GRAMMAR ([N])

| # | Location | Current Text | Fixed Text |
|---|---|---|---|

---

### MISSING INFO ([N])

| # | What's Missing | Where to Add | Suggested Copy |
|---|---|---|---|

---

### CLEAN ✓

Sections with no issues: [list them]

---

**Overall:** [1–2 sentence summary of copy health — e.g. "3 factual errors found, all in the hero and pricing sections. Docs match everywhere else."]

---

## Step 6 — Ask Before Fixing

After the report, always ask:

> Found [N] issues. Want me to apply all fixes, pick specific ones, or keep this as reference only?

**Rules for applying fixes:**

| Page Type | Can I apply the fix? |
|---|---|
| Blog posts (`/blog/`) | Yes — via MCP after confirmation |
| Docs pages (`/docs/`) | Yes — via MCP after confirmation |
| Landing / product / pricing pages | Show exact change, wait for explicit confirmation per fix |
| Homepage, About | Show exact change, wait for explicit confirmation per fix |

Never bulk-apply across multiple pages. Confirm each page separately.
Never change meaning, add new sections, or rewrite tone — only fix what is factually wrong or misspelled.

---

## Multi-Page Audit

When given multiple URLs, run each page through Steps 1–5 sequentially. Output one full report per page. After all reports are shown, ask once about applying fixes across all of them.

---

## Brand Detection

Detect the brand from the domain in the URL. This determines which MCP server to use **only when applying fixes in Step 6** (page fetching uses WebFetch + `.md`, no MCP needed):

| Domain | Brand | MCP Server (for fix application) |
|---|---|---|
| nexterwp.com | NexterWP | wp-nexterwp |
| uichemy.com | UiChemy | wp-uichemy |
| theplusaddons.com | The Plus Addons | wp-theplusaddons |

---

## Hard Rules

- Always fetch pages as `.md` via WebFetch — never raw HTML
- Never apply any fix to live pages without explicit user confirmation
- Never rewrite tone, meaning, or add new content — fix only what is wrong
- Never touch post slug, author, date, or any field except content
- Keep the full report in the Claude session — no Slack, no Notion, no external delivery
- If a `.md` fetch returns the homepage index instead of page content, stop — RankReady plugin may have regressed below v1.1.1-beta.1

---

## Plugin Requirements

This skill requires **RankReady v1.1.1-beta.1 or higher** on the target site. Earlier versions had a bug where `.md` URLs for non-blog CPTs returned the homepage index instead of page content. Bug reported via GitHub issue [#1](https://github.com/adityaarsharma/rankready/issues/1) and fixed in v1.1.1-beta.1 (May 2026).

If a `.md` fetch returns the homepage index instead of page content:
1. Check the plugin version on the affected site
2. If below v1.1.1-beta.1, update the plugin (download from GitHub releases or use the WordPress plugin updater)
3. Re-test the URL — should now return correct page content with YAML frontmatter
