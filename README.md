# report-renderer

Turns a Markdown report with LaTeX maths into one self-contained HTML page: maths rendered by
KaTeX ahead of time, fonts and figures embedded, collapsible layers, previews of cited items, and
display formulas that break by fixed rules on narrow screens. How reports look and are written:
[STYLE.md](STYLE.md).

## Use

```bash
~/Developer/report-renderer/render.sh path/to/report.md
```

writes `path/to/report.html`. Needs pandoc and Node; KaTeX (pinned in `package.json`) is
installed into this folder on first use.

Every project uses this one copy; projects keep no renderer of their own. Where it is missing
(e.g. in a fresh cloud session):

```bash
git clone https://github.com/abeeisnotabug/report-renderer ~/Developer/report-renderer
```

## Files

| File | What it does |
| --- | --- |
| `render.sh` | Finds pandoc, installs KaTeX if needed, runs `render.mjs`. |
| `render.mjs` | Markdown to HTML with pandoc, maths with KaTeX, page style, embedded figures. |
| `breaks.mjs` | Regroups display formulas so the browser breaks them by the rules in STYLE.md. |
| `listcheck.mjs` | Warns, at every render, about a wrapped line inside a list item that starts with a list marker ("1. ", "- ") after a line that stops mid-sentence: pandoc would start a nested list there and cut the sentence. |
| `tikz2svg.sh` | Turns a TikZ figure (`fig.tex`, a standalone document) into `fig.svg` next to it, with the text as outlines: `tikz2svg.sh fig.tex`. Needs latex and dvisvgm. |
| `layers.lua` | Pandoc filter: folding sections and items, links, "Uses:" lines, routes pages. Markup described at its top. |
| `layers.css`, `layers.js` | Style and script of layered pages. |
| `livefig.js` | Interactive figures: sliders, switches, choices and points dragged with mouse or finger, drawn in SVG in the theme's colours. Markup `::: {.live src="live-<id>.js" #fig-<id>}` (caption inside); render.mjs puts the script and this library into the page, only on pages that have such a figure. Manual (API, example, label maths, rules): the comment at its top; when to use one: STYLE.md, "Interactive figures". |
| `themes/` | Optional colour themes: `theme: <name>` in a report's YAML header adds `themes/<name>.css` after the other styles (a block from `/* live figures` to `/* end live figures */` only on pages with interactive figures). `fsu.css`: the talk kit's FSU colours, light and dark, one colour per fold type; the standard for every new report (RMB, 2026-11-26), set by the starter and the brief templates. |
| `skill/paper-companion.md`, `skill/topic-introduction.md`, `skill/lecture-companion.md` | What differs for each of the three types of report; `STYLE.md` holds for all. |
| `skill/starter/`, `skill/demo/` | For every type: an empty report to copy (`report.Rmd`: header, Notation, final section), and a page `demo.md` showing each teaching device of `STYLE.md` once, with placeholders (markup only, not a model for structure). |
| `phone-check.js` | Opens a rendered page in WebKit at 440 px with every fold open and lists page width, scrolling formulas, dead anchors and cross-page links: `node phone-check.js /abs/path/report.html`. On a page with interactive figures also, in light and dark mode: every slider to its ends, every switch flipped, every option, every point to its limits, with script errors and page widening after each move. Needs Playwright (Homebrew's global npm). |
| `tools/` | Scripts used around report runs: `figures-splice.py` (cuts a companion's figure list for the figure workers, then puts their fragments at the markers `<!-- live: <id> -->` in the parts and copies the scripts to `live/`); `punches.py` (`items`: every item's statement for the punch stage; `insert`: writes need lines and punches into the parts); `status-to-source.py` (old status lines into Source folds). |
| `page-text.mjs` | Writes a rendered report page as plain text in reading order, with every fold opened and marked by start and end lines with its title, headings kept, formulas as TeX: `node page-text.mjs /abs/path/report.html [out.txt]`. An interactive figure is one line, `[interactive figure: <caption>; controls: <labels>]`. For the blind review of a report. Needs Playwright (as `phone-check.js`). |
| `talk/notes-dump.mjs` | Writes a deck's speaker notes as plain text, per slide and state (`slide 03 state 01:` and one `·` line per note), from the deck folder's `slides*.html` in file-name order: `node talk/notes-dump.mjs <deck folder> [out.txt]`. For the blind review of a talk. No dependencies. |
| `skill/SKILL.md` | The report-writing skill: the workflow around STYLE.md (read, write the layers, render, check). Linked into Claude's skills as `~/.claude/skills/report-writing` (`ln -sfn ~/.agent-skills-shared/report-writing ~/.claude/skills/report-writing`; `~/.agent-skills-shared/report-writing` is itself a link to `skill/` here). |
| `talk/` | The talk kit: one self-contained HTML talk per deck folder (`talk/build.mjs`), with steps, animated pictures, live sliders, a presenter view with bullet notes and the light and dark FSU themes; checks `shoot.mjs`, `test-walk.mjs`, `test-live.mjs`; an empty deck to copy, `starter/`; a deck `demo/` showing each mechanism once; brief templates `briefs/`. `talk/SKILL.md` is the talk-writing skill, linked like report-writing (`~/.agent-skills-shared/talk-writing`). |
| `site/index.md`, `site/publish.sh` | The general index of all projects' reports, and the script that renders it and copies it with the listed reports to the group server scotty (`~/ShinyApps/reports/`, VPN needed). |

A change here changes every report the next time it is rendered.
