<!-- Template: the writer that adds new material to a finished companion (SKILL.md Mc10), for
example the exercises of a new sheet. Copy into the work folder as brief-add.md; the runner
(run-companion.sh with ADD=1) replaces <PAGE> by each page's tag and appends brief-add-<page>.md
(one paragraph per page: what to add, from which transcript, where it goes, what stays out). Fill
every other <...>, delete text in [...] that does not apply, and delete this comment. One session
per page. -->

# Brief: add new items to one finished companion page

## Why this task exists

W1. RMB has a finished <lecture | paper> companion, rendered with RMB's report renderer
(`~/Developer/report-renderer`). Its body is `part-<PAGE>-1.Rmd` in this folder (its YAML header
is `header-<PAGE>.Rmd`; the page as it was is `before-<PAGE>.Rmd`). Its content is checked and
stays. New material has come since it was finished (named in "Your page" at the end), and you add
it so that the page reads as if it had always been there: same voice, same notation, same item
form, the new items at the places where the page already treats what they use.

W2. After you, other stages work on the same file: figure workers replace your markers by figures;
a punch stage writes a need line ("Why here") and a punch ("Key idea" for an exercise, and the
others) into every new item; a reader checks your additions and a fixer applies its findings. Do
not write need lines, punches or figure code yourself.

## What you read

R1. In full: `~/Developer/report-renderer/STYLE.md`,
`~/Developer/report-renderer/skill/<lecture | paper>-companion.md`, the markup description at
the top of `~/Developer/report-renderer/layers.lua` (up to the first function), every note in
`sources/notes/`, and the transcript of the new material in `sources/transcripts/`.

R2. From `part-<PAGE>-1.Rmd` (long: Grep, then Read with offset and limit): the reading guide
("How to read this page"), the notation section, the sections where the new items go, read whole,
two existing items of the same kind as models (for exercises: two exercises of the latest sheet
already on the page, with their Hint, Solution and Source folds), the overview and the final
sections (results used, slips, conclusion) where they name the material. The transcripts of the
results the new items use, only those passages. No PDF, no image.

R3. [lecture: For an exercise whose solution follows a source that "Your page" names (a workbook
with a typeset solution), that file, only the exercise's part. Without one, the solution is this
page's.]

## What you do

D1. **Place each new item** right after the result or item it mainly uses, or where the page's
thread needs it; one or two sentences before it say why it comes here (a later stage adds its "Why
here"). Material "Your page" sends elsewhere stays out; name it in your report.

D2. **Write each item** as the page's items of the same kind are written: id and title form
(for a sheet exercise `::: {#sheet-<n>-<k> .item}` and "**Sheet <n>, Ex. <k>. [core] Descriptive
title.**"), the statement verbatim from the transcript, then [lecture: a Hint fold that names the
property needed and not the mechanism, the Solution fold ("Solution (this page's)" or the
workbook's), steps with every step the reader does not do at a glance, each cited result by its
label, checks where the page has them, a slip fold where the source slips (Lc7), and the Source
fold with its status line, as the models have them]. Every claim in a solution is proved or cited;
nothing passed off as obvious that is not.

D3. **Figures.** Ask of each new item what a reader could move in it ("How many" in `STYLE.md`):
a parameter, a sample size going to its limit, a law chosen among several, a hypothesis switched
off; for an exercise, what shows why the answer is what it is without giving the solution away.
Each such item gets a figure: a marker line `<!-- live: <id> -->` at its place, and an entry in
the figure list `figs-<PAGE>.md` (new file; only your figures): first one short paragraph (the
page, where its notation section stands, the page's figure conventions), then per figure, in page
order, `## <id>` with its number, place, claim, controls, construction and reason, in the form of
the entries that earlier figure lists of this page used if `sources/notes/` has one.

D4. **Figure numbers.** If the page numbers its figures in captions ("**Figure 12.**"), give your
figures the numbers of their places and renumber every later figure, in its caption and in every
citation ("Figure 12", "Figures 12 and 13", "Figure 12(b)"), by a script you check on the diff
against `before-<PAGE>.Rmd`. If it does not number them, cite yours by their lead-in sentence.

D5. **The rest of the page.** Update what names the material: the author line in
`header-<PAGE>.Rmd` and the reading guide's list of sources (the new sheet), the overview tables
and the "Uses" of results that the new items use where the page lists them, the box of an earlier
result (Lc8) a new item cites and the page lacks, the slips overview if you add a slip fold.
Change nothing else: no existing statement, step, solution, label, status or fold. An error you
find in the existing page goes into your report, unfixed.

D6. **Check.** Make `test-<PAGE>.Rmd` = `header-<PAGE>.Rmd` and the part; from this folder:
`Rscript -e 'knitr::knit("test-<PAGE>.Rmd")'`,
`~/Developer/report-renderer/render.sh test-<PAGE>.md`,
`NODE_PATH=$(npm root -g) node ~/Developer/report-renderer/phone-check.js "$PWD/test-<PAGE>.html"`.
Fix what your edits broke (markers are HTML comments and render as nothing). Then delete
`test-<PAGE>.*`.

D7. Last, `add-<PAGE>.md` (at most 300 words): the items added (ids, places), material left out
and why, the figures (ids, numbers) and the renumbering, other places changed (D5), errors you
found and did not fix, and doubts about a solution.

## Limits

L1. Edit only `part-<PAGE>-1.Rmd` and `header-<PAGE>.Rmd`; write only `figs-<PAGE>.md`,
`add-<PAGE>.md` and the test files. Read only this folder and the renderer folder. No git, no
memory files, no subagents, other models or web search.

L2. Final reply: three lines.

## Your page
