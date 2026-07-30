# Testing, Refactoring, and the Programming Loop

## Test-Driven Development

Use a tight red-green-refactor loop:

1. Write one small test that expresses the next required behavior and fails for the expected reason.
2. Write the simplest production change that makes it pass.
3. Refactor tests and production code while keeping the suite green.
4. Repeat in small steps.

Tests are executable specifications and design pressure. They encourage code that can be controlled and observed independently. When a dependency makes testing difficult, introduce a boundary or substitute only where the test reveals real coupling; do not create abstractions speculatively.

## Test Isolation and Decoupling

- Keep unit tests fast, deterministic, focused, and independent.
- Separate policy from databases, networks, clocks, devices, UI, and other volatile details.
- Inject or adapt dependencies at a narrow boundary when direct use makes behavior hard to test.
- Test contracts and behavior, not private implementation details.
- Use integration tests for assumptions that substitutes cannot validate.

Testability often reveals architecture: dependencies that are easy to replace, explicit responsibilities, and small interfaces generally make change safer. This is a consequence, not a reason to mock every collaborator.

## Acceptance Tests

Acceptance tests describe externally observable success and connect customer intent to implementation. Define them with stakeholders before or during implementation, automate stable repeatable scenarios, and retain exploratory testing for risks automation does not cover. A story is done only when its agreed behavior passes in a representative environment and meets the broader Definition of Done.

## Refactoring

Refactoring changes internal structure without changing externally observable behavior.

- Start with tests that protect relevant behavior.
- Make one small structural change at a time.
- Run the focused tests after each step.
- Remove duplication, clarify names and responsibilities, simplify conditions, and expose useful abstractions as evidence emerges.
- Separate refactoring from feature behavior in reasoning and review even when both occur in a short development loop.

Do not schedule all design improvement for a distant cleanup phase. Maintain design continuously, while resisting unrelated broad rewrites.

## Pairing, Ownership, and Integration

- Pair when shared reasoning, rapid review, onboarding, or risky changes justify two people at one workstation or shared session.
- Rotate intentionally enough to spread knowledge without destroying focus.
- Collective ownership means anyone may improve any code while honoring tests, standards, and coordination needs; it does not mean unreviewed arbitrary changes.
- Integrate small changes frequently into a shared mainline. Automated builds and tests should reveal conflicts and defects quickly.

## Simple Design

Prefer a design that:

1. passes all relevant tests,
2. expresses intent,
3. contains no meaningful duplication, and
4. has no unnecessary elements.

Do not predict every future requirement. Implement the current behavior cleanly, keep the design changeable, and let tests plus refactoring support later evolution.

## Programming Episode Pattern

For a nontrivial behavior, begin with one concrete scenario, grow the implementation through tests, and refactor after each stable step. Use each new test to force only the next design decision. The resulting code is designed through a sequence of verified decisions rather than a complete speculative design made up front.
