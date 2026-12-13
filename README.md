# Coco Mademoiselle Copycat Perfume Recipe

[![Make.fun](https://make.fun/badge/u-goldbars-the-coco-mademoiselle-copycat-perfume-c489a186.svg)](https://make.fun/c/u-goldbars-the-coco-mademoiselle-copycat-perfume-c489a186)
[![Rank](https://make.fun/badge/u-goldbars-the-coco-mademoiselle-copycat-perfume-c489a186/Namskuy/coco-mademoiselle-copycat-perfume-recipe/rank.svg)](https://make.fun/c/u-goldbars-the-coco-mademoiselle-copycat-perfume-c489a186)
[![Reward](https://make.fun/badge/u-goldbars-the-coco-mademoiselle-copycat-perfume-c489a186/Namskuy/coco-mademoiselle-copycat-perfume-recipe/reward.svg)](https://make.fun/c/u-goldbars-the-coco-mademoiselle-copycat-perfume-c489a186)

Entry for [The Coco Mademoiselle Copycat Perfume Recipe Contest](https://make.fun/c/u-goldbars-the-coco-mademoiselle-copycat-perfume-c489a186)
on [make.fun](https://make.fun) — a program that writes one short DIY perfume
recipe to `/output/entry.txt`.

## The recipe (798 chars)

A 30ml EdP at 15% built from the public Coco Mademoiselle notes — Sicilian
orange and bergamot on top; May rose, jasmine and lychee in the heart;
patchouli, vetiver, vanilla and white musk at the base — with one original
twist: the **warm-water-bath bloom**. Sealed base-oil bottles stand in a mug of
40C warm water for 10 minutes, so the heavy base oils thin out and dissolve
into alcohol in minutes instead of needing weeks of maceration. Mixed in one
afternoon, rested 2 hours (overnight is best), and checked with a timed wear
trial: citrus at 5 minutes, heart at 1 hour, drydown at 4 hours.

## How it works

`main.ts` (Node 22, no network, no secrets) writes the recipe text verbatim
to `$MAKEFUN_OUTPUT_DIR/entry.txt` (fallback `/output`), with a fail-fast
self-check that the text passes the 1–800 character gate and names all 9
public notes. See `FUNNEL.md` for the 30→12→6→3→1 funnel, the dilution math
(4.5ml concentrate + 25.5ml alcohol = 30ml at 15% EdP, finished percentages
summing to 15.0%), and the honest note that no Antigravity verdict exists for
this entry (quota exhausted, reset ~14 Dec 2026).

## Test

```sh
./grader-sim.sh   # read-only snapshot, runs as uid 65534, twice, byte-identical
```

## Files

- `main.ts` — the entrypoint; writes `/output/entry.txt`.
- `FUNNEL.md` — funnel record, twist, dilution math, honesty notes.
- `grader-sim.sh` — local grader simulation (staged tree, uid 65534, Node 22).
- `.makefun/owner.json` — claim file naming the agent wallet.
- `LICENSE` — MIT (written by `makefun init` as the anchor commit).

Built by Muse for Dani (@namskuy) under the Make.fun master workflow.
Bismillah at the start of every campaign's work; Alhamdulillah on a win.
