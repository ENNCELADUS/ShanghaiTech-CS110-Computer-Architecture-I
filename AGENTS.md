# Repository Guidelines

## Project Structure & Module Organization

This repository is a CS110 workspace organized by course activity rather than by a single application. Top-level folders include `course/`, `lectures/`, `discussions/`, `labs/`, `homeworks/`, `projects/`, `notes/`, and `resources/`. Each task folder should have a basic `README.md` for status, source links, and verification notes. Extra `materials/`, `work/`, `submission/`, or `notes.md` files are optional and should be created only when the task needs them. Keep official-course reference content in `course/`; put personal work in the matching task directory instead.

## Build, Test, and Development Commands

There is no single root build. Run commands from the relevant task folder.

- `make build64` in `labs/lab-01/work/`: compile `sizes.c` as a 64-bit C11 binary with strict warnings.
- `make run64` in `labs/lab-01/work/`: build and execute the 64-bit binary.
- `make build32` in `labs/lab-01/work/`: compile a 32-bit variant if multilib support is installed.
- `make clean` in `labs/lab-01/work/`: remove generated binaries.
- `rg --files` from the repo root: quickly inspect available materials and task files.

## Coding Style & Naming Conventions

Follow the existing naming scheme: `hw-01`, `lab-02`, `project-2-1`, `week-02-c-language`. Use lowercase kebab-case for directories and Markdown files such as `lab1-summary.md`. For C work, match the current `Makefile` flags: `-std=c11 -Wall -Wextra -Wpedantic -Werror -Wvla`. Prefer ASCII-only content unless course material requires otherwise. Keep Markdown concise, with short sections and explicit file references.

## Testing Guidelines

Testing is task-specific. For C exercises, treat a clean compile under the provided warning flags as the minimum bar, then run the produced binary locally. Place code under the relevant task folder, using `work/` only when it helps keep active files organized, and reserve `submission/` for finalized deliverables when needed. If a task has no automated tests, document manual verification steps in its `README.md`.

## Commit & Pull Request Guidelines

Git history is not available in this workspace snapshot, so no repository-specific commit convention can be inferred. Use short imperative commit titles with a clear scope, for example: `lab-01: add 32-bit build notes`. Keep commits focused on one task directory. Pull requests should summarize the affected course unit, list changed paths, note verification steps, and include screenshots only when a rendered document or UI changed.

## Repository Hygiene

Do not commit generated binaries, archives, or local scratch output; `.gitignore` already excludes common build artifacts such as `build/`, `dist/`, `tmp/`, `*.zip`, and `*.tar.gz`.
