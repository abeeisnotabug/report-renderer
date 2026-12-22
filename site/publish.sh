#!/bin/sh
# Renders site/index.md and copies it and the listed reports to the group server scotty
# (university VPN needed). Served at https://scotty.ads.uni-jena.de/rshiny/li53vet/reports/
# (behind the URZ login). Render the reports themselves first. To add a project: a folder
# variable, a list of its pages, a copy loop, and a section in index.md.
set -e
here=$(cd "$(dirname "$0")" && pwd)
stage=$(mktemp -d)

"$here/../render.sh" "$here/index.md"
cp "$here/index.html" "$stage/index.html"

# MLTS count and survival: lit/<folder>/<page>.html -> mlts/<folder>/<page>.html
# (survival-overview is left out on purpose: notes on an unpublished manuscript)
mlts="$HOME/Documents/Works/FSU Jena/Projekte/MLTS Count and Survival/lit"
for page in basics/survival basics/gp-ou-crash-course basics/radon-nikodym-report \
            henderson-2000/hdd-background henderson-2000/henderson-2000 \
            wang-zhong-2025/wz-likelihood wang-zhong-2025/wang-zhong-2025 \
            sorensen-2026/kalman-intro; do
  mkdir -p "$stage/mlts/$(dirname "$page")"
  cp "$mlts/$page.html" "$stage/mlts/$page.html"
done

# Stochastik: the Stochastik II lecture companions (2026/27, one page per finished chapter) ->
# stochastik/stochastik2/<page>.html
stoch="$HOME/Documents/Ausbildung/Mathe/8. Semester/Stochastik Perkowski"
mkdir -p "$stage/stochastik/stochastik2" "$stage/stochastik/stochastik3"
for page in ch1-conditional-expectation ch2-construction ch3-martingales ch4-markov-chains; do
  cp "$stoch/26-WS-Stoch2/companion/$page.html" "$stage/stochastik/stochastik2/$page.html"
done
# the Stochastik III chapter 1 companion in two versions, Claude's and Gemini's (RMB, 2026-12-04)
cp "$stoch/24-WS-Stoch3/companion/ch1-gaussian-processes-Claude-fsu.html" "$stage/stochastik/stochastik3/ch1-gaussian-processes-Claude-fsu.html"
cp "$stoch/24-WS-Stoch3/companion-gemini/ch1-gaussian-processes-Gemini-fsu.html" "$stage/stochastik/stochastik3/ch1-gaussian-processes-Gemini-fsu.html"
# the Stochastik III chapter 2 companion (RMB, 2026-12-09)
cp "$stoch/24-WS-Stoch3/companion/ch2-brownian-motion-poisson.html" "$stage/stochastik/stochastik3/ch2-brownian-motion-poisson.html"

# the topic introduction on probability kernels (RMB, 2026-12-09) -> stochastik/kernels.html
cp "$stoch/26-WS-Stoch2/kernels/kernels.html" "$stage/stochastik/kernels.html"

# CCFA and LST-R: the topic introduction -> ccfa/cc-in-lstr.html, the talk (version 3) ->
# ccfa/cc-lstr-talk.html
ccfa="$HOME/Documents/Works/FSU Jena/Projekte/Tobi/CCFA and LST-R/reports"
mkdir -p "$stage/ccfa"
cp "$ccfa/cc-in-lstr/cc-in-lstr.html" "$stage/ccfa/cc-in-lstr.html"
cp "$ccfa/../talks/cc-lstr-v3/cc-lstr-talk.html" "$stage/ccfa/cc-lstr-talk.html"
# the Paper 3 topic introduction, Claude's and Gemini's versions (names keep "claude"/"gemini"; RMB, 2026-12-07)
cp "$ccfa/paper3-guide-claude/paper3-guide-claude.html" "$stage/ccfa/paper3-guide-claude.html"
cp "$ccfa/paper3-guide-gemini/paper3-guide-gemini.html" "$stage/ccfa/paper3-guide-gemini.html"

chmod -R a+rX "$stage"
rsync -a --delete "$stage/" li53vet@scotty.ads.uni-jena.de:/home/FSUJENA/li53vet/ShinyApps/reports/
rm -rf "$stage"
echo "published: https://scotty.ads.uni-jena.de/rshiny/li53vet/reports/"
