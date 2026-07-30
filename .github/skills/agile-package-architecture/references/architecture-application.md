# Applying Package Architecture

## Dependency Graph First

Package structure is not just a directory tree. Draw or inspect compile-time and runtime dependencies, identify incoming and outgoing edges, and distinguish stable policy from volatile details. Build order should follow an acyclic graph. If a weakly ordered build or coordinated release is required, make that coupling explicit.

## Stability Metrics

For a component:

- $C_a$ is afferent coupling: external components that depend on it.
- $C_e$ is efferent coupling: external components it depends on.
- Instability is $I = C_e / (C_a + C_e)$, from $0$ maximally stable to $1$ maximally unstable.
- Abstractness is $A = N_a / N_c$, the ratio of abstract types to total relevant types, adapted carefully for the language.
- Distance from the balanced main sequence is often represented as $D = |A + I - 1|$.

Treat these as prompts for investigation. Generated code, frameworks, type systems, dynamic calls, and runtime wiring can make raw counts misleading. Compare trends within one codebase rather than ranking teams or unrelated systems.

## Interpreting the Main Sequence

- Stable and abstract components can carry enduring policy contracts.
- Unstable and concrete components can change readily as details evolve.
- Stable and concrete components risk a "zone of pain": many dependents but little extension mechanism.
- Unstable and highly abstract components risk a "zone of uselessness": abstraction no stable policy needs.

A distance score does not demand immediate refactoring. Confirm actual change cost, release friction, and ownership constraints.

## Top-Down Design Caveat

Package boundaries are difficult to design completely before implementation because they express change, reuse, and release patterns that emerge through development. Start with a plausible simple structure, then evolve it as dependencies and use cases become concrete. Architecture is not merely a top-down decomposition of functions.

## Factory and Dependency Boundaries

Object creation often introduces dependencies on concrete implementations. Keep construction near the composition root or use a factory owned by the appropriate policy boundary. Substitute factories in tests when creation itself is the dependency under test. Do not replace simple constructors with elaborate factories unless they break a real dependency cycle, select among implementations, centralize lifecycle policy, or improve test control.

## Change Sequence

1. Capture the current dependency graph and release/build impact.
2. Choose one costly cycle or wrong-way dependency.
3. Protect behavior with focused tests.
4. Move or introduce a minimal policy-owned abstraction.
5. Relocate implementation details and composition code.
6. Verify compilation, tests, packaging, and deployment independently where independence is the goal.
7. Recompute metrics only as supporting evidence.
