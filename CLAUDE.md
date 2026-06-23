# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repository is

A personal student workspace for ShanghaiTech **CS110 / CS110P (Computer Architecture)**, not a single application. It is organized by course activity, and each activity has its own conventions, tooling, and even its own agent persona. There is no root build, test, or lint — always operate from the relevant task folder.

## Context-dependent behavior (read this first)

Directory-scoped `AGENTS.md` files override the default engineering persona. Check for one before starting work:

- `lectures/AGENTS.md` — In `lectures/`, act as a **patient academic tutor**, not a software engineer. Explain concepts for exam review in concise Chinese with English technical terms. Do not write code unless explicitly asked. See `lectures/README.md` for the lecture→topic map.
- `projects/project-3/AGENTS.md` — This is a graded **benchmark-integrity** assignment. Optimize the algorithm in `src/optimized.c` only; never read judge files/paths, write cross-run caches, use lifecycle hooks to move work outside the measured function, special-case benchmark inputs, or modify trusted files (`bench.sh`, `judge.sh`, `src/baseline.c`, `src/nbody.h`, `Makefile`). When unsure whether an optimization is allowed, choose the general algorithmic implementation.
- Root `AGENTS.md` — repository hygiene and naming conventions (below).

## Directory layout

- `course/` — read-only course-admin reference (schedule, grading, links, reading list) distilled from the official page. Keep personal work out of here.
- `lectures/` — slide PDFs (`slides/`), per-lecture study notes as an Obsidian vault (`notes/L1.md`…), and exam prep (`midterm1/`, `midterm2/`, `final/`).
- `labs/` (`lab-01`…`lab-14`), `homeworks/` (`hw-01`…`hw-08`), `discussions/` — handouts and solutions per task.
- `projects/` — six CS110P milestones. `project-2-x` are SpinalHDL CPUs; `project-3` is C performance optimization; `project-1-1` includes a C RISC-V assembler.
- `notes/` — cross-cutting personal study notes.
- `tools/venus.jar` — Venus RISC-V simulator for running `.s` assembly (used in early labs).

## Build & run by task type

Run from the task's own directory. Common patterns:

**C labs/homeworks** — each has a `Makefile`. Standard warning flags are strict: `-Wall -Wextra -Wpedantic -Werror` with `-std=c11`/`-std=gnu11`. Match the existing Makefile's flags. A clean compile under these flags is the minimum bar; then run the produced binary. Targets vary per lab (e.g. lab-13: `make part1`, `make test1`, `make part2_3_opt`).

**RISC-V assembly** (`.s` files in early labs) — run with the Venus simulator: `java -jar tools/venus.jar <file>.s`.

**SpinalHDL CPU projects** (`project-2-1`, `project-2-2`) — Scala/SBT + custom submodules. First run `git submodule update --init --recursive` (pulls `makefile-spinal`, `magicleda`, `makefile-riscv`). Run `make` from the project root; tests are `make TestRV32IPart` / `make TestRV32IFull`, which build RISC-V test binaries (needs the `riscv-none-elf` toolchain on PATH, else falls back to `prebuilt/*.bin`) and run the SpinalHDL sim via SBT.

**project-3** (molecular dynamics) — `cd src && make`. Build uses `gcc -O0 -fopenmp -mavx2 -mfma`. Edit only `src/optimized.c` (see integrity rules above).

## Conventions

- Naming: lowercase kebab-case directories matching the existing scheme (`hw-01`, `lab-02`, `project-2-1`).
- Each task folder should carry a `README.md` with status, source links, and verification notes. Optional `materials/` (official copies), `work/` (active files), `submission/` (final deliverables), `notes.md` — create only when needed.
- Git: `projects/project-2-2` and `projects/project-3` are submodules; the SpinalHDL projects nest further submodules. Keep commits scoped to one task directory with short imperative titles (e.g. `lab-01: add 32-bit build notes`).
- `.gitignore` already excludes build artifacts, `*.pdf` under `lectures/`, lab binaries, and the Venus jar — do not commit these.
