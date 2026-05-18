---
name: cs110-exam-analysis
description: Analyze CS110 Computer Architecture exam PDFs, solution PDFs, or past papers in this lectures workspace. Use when asked to identify exam scope, summarize tested knowledge points, create Markdown study guides, compare questions to lecture slides, or add links to slide PDFs under slides/ for CS110 midterms, finals, quizzes, or practice exams.
---

# CS110 Exam Analysis

## Goal

Create a Chinese Markdown exam-scope guide that explains what a CS110 Computer Architecture paper tests and links each question or topic to the relevant lecture slide PDFs.

Prioritize teaching usefulness over raw summary. The output should help a student review for exams.

## Workflow

1. Read local project instructions first when present, especially `AGENTS.md`.
2. Locate the exam PDF and lecture slides.
   - Prefer `rg --files`.
   - Slides usually live under `slides/` and are named like `L02. Info Representation_26.pdf`.
3. Extract PDF text with `pdftotext -layout`.
4. Render or inspect pages that contain diagrams, datapaths, circuits, timing charts, tables, or waveforms.
   - Use `pdftoppm` when available.
   - Use visual inspection for diagram-heavy questions.
5. Identify each question's tested concepts, not just the answer.
6. Map concepts to slide PDFs.
   - Use slide filenames and keyword checks with `pdftotext` / `rg`.
   - Do not invent page-level slide references unless verified.
   - If mapping is uncertain, mark it as likely or omit it.
7. Write or update a Markdown file named from the exam stem, for example:
   - `2026_mid1_solution.pdf` -> `2026_mid1_knowledge_points.md`
   - `midterm2_solution.pdf` -> `midterm2_knowledge_points.md`

## Output Convention

Use concise Chinese by default.

The Markdown guide should contain these sections unless the user asks otherwise:

1. `# <Exam> 考点汇总`
2. `## 1. 一句话先讲清`
   - One plain-language sentence summarizing the whole paper.
3. `## 2. 总体考查范围`
   - Bullet list of broad knowledge areas.
4. `## 3. 对应 Slides 速查`
   - Table mapping modules to slide PDF links.
5. `## 4. 按题号看考点`
   - One subsection per question.
   - Include `对应 slides：` immediately after the question introduction.
   - Explain what is tested, how it is tested, and common traps.
6. `## 5. 按知识模块复习`
   - Group the same content by knowledge area for review.
7. `## 6. 最容易混的点`
   - Short numbered list of confusions.
8. `## 7. 复习优先级`
   - Highest priority, second priority, and basic points.
9. End with `你可以这样记：` or a compact memory hook.

Use relative links inside the Markdown file:

```markdown
[L13. Pipeline_26.pdf](<slides/L13. Pipeline_26.pdf>)
```

Use angle brackets around paths containing spaces.

## Slide Mapping Guide

Use this mapping as a starting point, then verify with local slide files:

| Topic | Slide PDF |
|---|---|
| Course overview, ISA big picture, performance motivation | `slides/L01. Intro_26.pdf` |
| Integer representation, floating point, rounding, NaN | `slides/L02. Info Representation_26.pdf` |
| C language, macros, preprocessing, compilation basics | `slides/L03. C Language_26.pdf` |
| C memory, pointers, stack, heap, malloc/free, text/static data | `slides/L04. C memory management_26.pdf` |
| RV32I basics, registers, load/store, arithmetic | `slides/L05. RISC-V-1_26.pdf` |
| Branch/jump, `jal`, `jalr`, calling convention, stack frames | `slides/L06. RISC-V-2_26.pdf` |
| RISC-V encoding, instruction formats, immediates, `lui`, `auipc` | `slides/L07. RISC-V 3_26.pdf` |
| CALL, assembler, linker, loader, relocation, dynamic linking | `slides/L08. CALL_26.pdf` |
| Combinational logic, CMOS, gates, truth tables, Boolean expressions | `slides/L09. Digital circuits and systems 1_26.pdf` |
| Sequential logic, registers, FSM, Moore/Mealy, timing analysis | `slides/L10. Digital circuits and systems 2_26.pdf` |
| Datapath basics | `slides/L11. Datapath_26.pdf` |
| Datapath controller and control signals | `slides/L12. Datapath & Controller 26.pdf` |
| Pipeline basics, CPI, hazards, forwarding, load-use stalls | `slides/L13. Pipeline_26.pdf` |
| Pipeline II, control hazards, advanced pipeline context | `slides/L14. Pipeline II_26.pdf` |

## Teaching Style

For each concept:

- Start from intuition before detail.
- Define terms before using them heavily.
- Explain formulas by naming every symbol.
- Include a small concrete example for RISC-V instructions, memory layout, datapath signals, pipeline hazards, or circuits.
- Add `易错点` when a concept is likely to be tested through traps.

Avoid:

- Just listing answers.
- Treating the task as a software code review.
- Over-explaining unrelated textbook material.
- Claiming a slide match without evidence.

## Quality Checks

Before finishing:

- Confirm all slide links point to existing files.
- Confirm question numbers, point values, and topic labels match the PDF.
- Confirm diagram-heavy questions were visually checked when text extraction is insufficient.
- Confirm the Markdown has both question-based and module-based review paths.
- In the final response, link to the generated Markdown file and mention any uncertain mappings.
