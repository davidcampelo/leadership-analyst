---
name: agile-modeling-case-studies
description: "Use when: writing use cases, domain models, UML class or sequence diagrams, reasoning from requirements to iterative architecture, designing application frameworks, or applying Agile principles and patterns through Payroll, Weather Station, or ETS-style case studies. Includes the source-code-as-design perspective."
user-invocable: true
disable-model-invocation: false
---

# Agile Modeling and Case Studies

Use models to answer a current design question, then validate them in executable code.

## Procedure

1. Read [use cases and UML](./references/use-cases-uml.md) for requirements, domain models, class diagrams, sequence diagrams, and real-time interactions.
2. Read [case-study reasoning](./references/case-study-reasoning.md) for iterative design, evolving abstractions, framework extraction, and design decision review.
3. Consult [source coverage](./references/source-coverage.md) when tracing a concept back to the book's sections and chapters.
4. Choose the smallest model that resolves the current ambiguity.
5. State assumptions, alternatives, and unresolved risks.
6. Implement or test a thin scenario; update the model when executable evidence disagrees.

## Guardrails

- The source code and tests are the final authority on implemented design.
- Do not produce diagrams as decorative documentation or imply precision that requirements do not support.
- Keep business decisions in domain policy rather than accidental UI, database, or framework details.
- Derive frameworks from repeated, validated structure rather than predicted reuse.
