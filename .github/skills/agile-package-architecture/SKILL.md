---
name: agile-package-architecture
description: "Use when: designing packages, components, modules, libraries, or release boundaries; diagnosing dependency cycles; applying REP, CCP, CRP, ADP, SDP, or SAP; evaluating stability, abstraction, coupling, cohesion, or architecture metrics. Summarizes Agile Software Development: Principles, Patterns, and Practices, Section 4."
user-invocable: true
disable-model-invocation: false
---

# Agile Package Architecture

Use this skill for architecture above the class level.

## Procedure

1. Read [package principles](./references/package-principles.md) for cohesion and coupling rules.
2. Read [architecture application](./references/architecture-application.md) for dependency cycles, stability metrics, boundaries, and practical sequencing.
3. Identify the unit of release, reuse, ownership, and change in the current system.
4. Map dependencies and the change pressures that cross candidate boundaries.
5. Select the principle that explains the observed cost; do not optimize every metric simultaneously.
6. Propose the smallest boundary or dependency change and verify it with build, test, and deployment evidence.

## Guardrails

- Package principles express competing forces, not a formula for one perfect decomposition.
- Use the repository's native unit, such as module, package, assembly, crate, service, or library.
- Metrics inform questions; they do not prove architecture quality.
- Avoid splitting deployables or libraries until release, ownership, reuse, or volatility warrants it.
