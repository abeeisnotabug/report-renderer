---
pagetitle: "Reports"
---

# Reports

Reports rendered with the shared report renderer, one page each. Every page is self-contained and
reads on a phone; within a project the pages link to each other.

**Contents**

- [MLTS count and survival](#mlts)
  - [Basics](#mlts-basics)
  - [Henderson, Diggle & Dobson (2000)](#mlts-henderson)
  - [Wang & Zhong (2025)](#mlts-wang-zhong)
  - [Sørensen (2026)](#mlts-sorensen)
- [Stochastik](#stochastik)
  - [Stochastik II companion](#stochastik-ii)
  - [Stochastik III](#stochastik-iii)
  - [Topic introductions](#stochastik-topics)
- [CCFA and LST-R](#ccfa)

## MLTS count and survival {#mlts}

Background for extending multilevel latent time series models to count and event outcomes.

### Basics {#mlts-basics}

- [Survival and counting processes with Stochastik II](mlts/basics/survival.html): hazard,
  compensator, censoring and the likelihood on a grid, many events, random hazards.
- [Gaussian processes and the Ornstein–Uhlenbeck process](mlts/basics/gp-ou-crash-course.html):
  a crash course for Henderson et al. (2000).
- [Densities, dominating measures and the Kiefer–Wolfowitz likelihood](mlts/basics/radon-nikodym-report.html):
  the Radon–Nikodym theorem and what a likelihood is when no measure dominates.

### Henderson, Diggle & Dobson (2000) {#mlts-henderson}

- [Background: the martingale route](mlts/henderson-2000/hdd-background.html): the paper's
  likelihood derived on a grid.
- [Summary of the paper](mlts/henderson-2000/henderson-2000.html).

### Wang & Zhong (2025) {#mlts-wang-zhong}

- [The joint likelihood](mlts/wang-zhong-2025/wz-likelihood.html): the paper's Eq. 8 derived,
  the nonparametric likelihood, and a Stan fit.
- [Summary of the paper](mlts/wang-zhong-2025/wang-zhong-2025.html).

### Sørensen (2026) {#mlts-sorensen}

- [The Kalman filter, and how Sørensen (2026) marginalises a DSEM](mlts/sorensen-2026/kalman-intro.html):
  what the filter computes, why it gives the marginal likelihood exactly, and how the paper gives
  a DSEM the filter's shape.

## Stochastik {#stochastik}

Lecture companions for Perkowski's Stochastik II and for Stochastik III: every result
of the lecture with the missing steps, intuitions, the exercises with hints and solutions, and
overviews.

### Stochastik II companion {#stochastik-ii}

Perkowski's Stochastik II, winter 2026/27: one page per finished chapter of the lecture notes.

- [Introduction and chapter 1: the conditional expectation](stochastik/stochastik2/ch1-conditional-expectation.html):
  the orthogonal projection in $L^2$, the construction of the conditional expectation, and its
  rules.
- [Chapter 2: construction of stochastic processes](stochastik/stochastik2/ch2-construction.html):
  finite-dimensional distributions, Kolmogorov's extension theorem, product measures, Gaussian
  processes, Markov chains and the Poisson process.
- [Chapter 3: martingales](stochastik/stochastik2/ch3-martingales.html): martingales and
  their transforms, stopping times and optional stopping, upcrossings and almost sure
  convergence, uniform integrability and $L^1$ convergence, Doob's inequalities and $L^p$
  convergence; with 41 interactive figures for the examples and counterexamples.
- [Chapter 4: Markov chains](stochastik/stochastik2/ch4-markov-chains.html): transition matrices,
  stationary and reversible measures, recurrence and transience, the fundamental theorem by
  coupling, and the ergodic theorem; with 30 interactive figures. Built before the lecture
  finished the chapter.

### Stochastik III {#stochastik-iii}

Galeati's notes (2024/25), one companion per chapter, with interactive figures. Chapter 1
(Gaussian processes, pre-Brownian motion and white noise) has two versions, Claude's and Gemini's:

- [Chapter 1 companion, Claude's version](stochastik/stochastik3/ch1-gaussian-processes-Claude-fsu.html)
- [Chapter 1 companion, Gemini's version](stochastik/stochastik3/ch1-gaussian-processes-Gemini-fsu.html)
- [Chapter 2 companion: Brownian motion and Poisson process](stochastik/stochastik3/ch2-brownian-motion-poisson.html):
  Kolmogorov's continuity criterion and the Brownian motion, its path properties (Hölder below
  $\frac12$, nowhere differentiable, Lévy's modulus, the iterated logarithm), Lévy processes and
  the Poisson and compound Poisson processes; with Sheets 2–4 and 20 interactive figures.

### Topic introductions {#stochastik-topics}

- [Probability kernels: one object for likelihoods, posteriors and Markov steps](stochastik/kernels.html):
  where kernels come from, kernel products as the path rule, Bayes' theorem as the reversal of a
  kernel, the conditional expectation as an integral against a kernel, Ionescu-Tulcea, and
  hierarchical models and Metropolis as chains of kernels; with 11 interactive figures.

## CCFA and LST-R {#ccfa}

Background for the paper "A Latent State–Trait Perspective on Cross-Classified Factor Analysis"
(with Tobias Koch).

- [The cross-classified model inside LST-R theory](ccfa/cc-in-lstr.html): how the CC factor
  model must be defined inside revised latent state–trait theory, the restrictions R1–R5 it
  adds, and where trait change, autoregression and noninvariance go; with a running example
  computed in R.
- [Talk, version 3: CC models inside LST-R in about 40 minutes](ccfa/cc-lstr-talk.html): the
  rebuilt talk in seven parts and a summary, from the design and its assumptions to the
  definitions, what follows and the open choice of the context; appendix A on what a fitted CC
  model reports, appendix B on further topics. Arrow keys step, S opens the presenter view, D
  switches light and dark.
- [Paper 3 guide, Claude's version: the CC-FA model as an LST-R model](ccfa/paper3-guide-claude.html):
  everything needed to write Paper 3, from the one-person experiment and the crossed design through
  the components, the CC model and the TSO model, what one study can and cannot tell, the related
  models and extensions, to the design, the models and the pitfalls of the illustration; with
  interactive figures.
- [Paper 3 guide, Gemini's version: CC-FA inside LST-R theory](ccfa/paper3-guide-gemini.html):
  parallel Gemini-built topic introduction covering the same Paper 3 foundations, equivalence
  theorems, five-way variance split, context-choice and identifiability limits, finite-occasion
  pitfalls, related models, and extensions, with 13 interactive figures.
