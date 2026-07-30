---
name: agile-design-principles
description: "Use when: diagnosing rigid, fragile, immobile, or overly complex code; reviewing object-oriented design; applying simple design or SOLID principles; evaluating responsibilities, extension points, substitutability, dependency inversion, or interface segregation. Summarizes Agile Software Development: Principles, Patterns, and Practices, Section 2."
user-invocable: true
disable-model-invocation: false
---

# Agile Design Principles

Use principles as diagnostic tools tied to concrete change pressures.

## Procedure

1. Read [agile design and SOLID](./references/agile-design-solid.md).
2. Identify the requested behavior, likely axes of change, current dependencies, and tests.
3. Name the observed design symptom and the specific principle that explains its cost.
4. Propose the smallest structural change that improves the current use case.
5. Verify behavior with tests and reassess whether the new abstraction is simpler in practice.

## Guardrails

- Do not score code by acronym compliance or force every principle into every design.
- A responsibility is a reason to change, not merely a method or task.
- Introduce abstraction around demonstrated volatility or policy boundaries, not imagined reuse.
- Preserve simple direct code when no meaningful design pressure exists.
