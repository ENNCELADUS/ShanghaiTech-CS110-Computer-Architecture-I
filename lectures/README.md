# Lectures — CS110 Study Vault

An Obsidian vault for understanding CS110 Computer Architecture, organized by lecture. Each lecture has an official slide PDF and a study note that distills it for review.

## Layout

- `slides/` — official lecture PDFs, `L01`–`L29`.
- `notes/` — per-lecture study notes (`L1.md`–`L29.md`), with figures in `notes/assets/Lxx/`.
- `midterm1/`, `midterm2/`, `final/` — past-exam solutions and knowledge-point summaries.
- `tmp/` — scratch space, not meant for review.

## Lecture map

| Unit | Lectures | Topic |
|------|----------|-------|
| Foundations | L01–L04 | Intro, info representation, C language, C memory |
| RISC-V | L05–L08 | ISA, assembly, CALL (compile/link/load) |
| Hardware | L09–L12 | Digital circuits, datapath, controller |
| Pipeline | L13–L15 | Pipelining, hazards, multi-issue |
| Memory | L16–L19 | Caches: fully-associative, direct-mapped, set-associative |
| Parallelism | L20–L24 | DLP, TLP, OpenMP, synchronization, MIMD |
| Systems | L24–L29 | OS & I/O, virtual memory, WSC/MapReduce, fault-tolerance, heterogeneous computing |

## How to use

- Read a note alongside its slide PDF; follow `[[Lxx]]` links to jump between related topics.
- Before an exam, start from the matching `knowledge_points.md`, then drill with the past solutions.
- Ask the AI agent to explain any knowledge point — its tutor behavior is defined in [AGENTS.md](AGENTS.md).

> Notes currently cover L1–L22; L23–L29 are slide-only.
