---
name: agile-design-patterns
description: "Use when: selecting, implementing, reviewing, or refactoring object-oriented design patterns including Command, Active Object, Template Method, Strategy, Facade, Mediator, Singleton, Monostate, Null Object, Factory, Composite, Observer, Abstract Server, Adapter, Bridge, Proxy, Stairway to Heaven, Visitor, Acyclic Visitor, Decorator, Extension Object, State, or Taskmaster."
user-invocable: true
disable-model-invocation: false
---

# Agile Design Patterns

Use a pattern only after identifying the forces and likely changes it resolves.

## Procedure

1. Read [behavioral patterns](./references/behavioral-patterns.md) for commands, algorithms, events, state, traversal, or extension behavior.
2. Read [structural and boundary patterns](./references/structural-boundary-patterns.md) for composition, interfaces, adapters, proxies, frameworks, and third-party boundaries.
3. Read [creation, global access, and null behavior](./references/creation-lifecycle-patterns.md) for factories, Singleton, Monostate, or Null Object.
4. State the design pressure, alternatives, and cost before naming a pattern.
5. Prefer the simplest language-native implementation and verify it through a concrete use case.

## Guardrails

- Patterns are reusable design arguments, not mandatory class diagrams.
- Do not introduce a pattern solely because its structure can be recognized.
- Account for concurrency, ownership, lifecycle, error handling, and testing in modern environments.
- Prefer dependency injection and explicit state over hidden global access.
