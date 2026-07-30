# Case-Study Reasoning

The source uses extended examples to show design emerging through mistakes, tests, reflection, and refactoring. Reuse that reasoning method rather than copying the example class structures.

## Iterative Architecture

1. Start from a rudimentary specification and enumerate concrete use cases.
2. Select a narrow, valuable scenario for the first iteration.
3. Write acceptance examples and focused unit tests.
4. Implement the simplest path, keeping external details behind boundaries where evidence already warrants it.
5. Reflect after the scenario: identify duplicated policy, change reasons, awkward tests, and dependency direction.
6. Extract abstractions only when multiple concrete cases reveal them.
7. Repeat, allowing the package structure and patterns to evolve.

The first design will contain mistakes. Small increments and tests make correction affordable; they do not eliminate the need for design judgment.

## Payroll Lessons

- Begin with business use cases such as adding or deleting employees, recording time or sales, changing classifications, and running payroll.
- Separate transaction/application commands from enduring domain entities.
- Keep schedules, payment methods, affiliations, classifications, and payroll calculations as distinct policies when they vary independently.
- Do not let developers silently invent business rules such as pay-period semantics; surface them as stakeholder decisions and tests.
- Use patterns such as Command, Strategy, Template Method, Factory, and Null Object only as concrete variation and construction needs emerge.
- Revisit package boundaries after implementation reveals actual closure, reuse, and dependency relationships.

## Weather Station Lessons

- Translate hardware and persistence APIs behind application-owned interfaces.
- Use Observer when independent views react to measurements, while defining event semantics clearly.
- Use Adapter, Bridge, Abstract Server, or Proxy to isolate specific interface, implementation, or location variations.
- Treat data history, setup, administration, and real-time measurement as different use cases with different risks.
- Plan releases as coherent use-case slices and list risks and deliverables explicitly.

## ETS and Framework Lessons

- Visitor is useful when report-like operations multiply over a stable element structure; State or tables clarify explicit finite-state behavior.
- A reusable framework should arise from common, proven workflows across applications.
- Separate a stable scoring or delivery skeleton from variable application policies.
- Template Method can encode the stable loop, while delegated strategies or collaborators reduce inheritance coupling.
- Taskmaster-style orchestration coordinates delivery without absorbing domain calculations.

## Pattern Selection Through Forces

For every proposed pattern, document:

- the concrete variation or dependency pressure,
- the simpler alternative,
- the behavior and contracts that must remain stable,
- lifecycle and failure semantics,
- the test that will demonstrate the pattern earns its complexity.

## Source Code Is the Design

The actual dependency graph, control flow, contracts, and behavior live in source code. Models can abstract, predict, and communicate, but they drift unless checked against implementation. Keep code readable enough to communicate design, tests executable enough to preserve intent, and supporting diagrams focused enough to update cheaply.

## Team and Organizational Contrast

Process and design practices depend on human collaboration. A team organized around trust, direct communication, feedback, and shared ownership can adapt its design. A company relying on rigid handoffs, isolated specialties, blame, and schedule pressure tends to amplify misunderstanding and technical debt. Diagnose organizational constraints when a technically sound practice repeatedly fails to take hold.
