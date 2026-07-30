# Agile Design and SOLID

## Design as Continuous Work

Software design is embodied in source code and dependency structure. Diagrams and models can guide discussion, but the executable system is the authoritative design. Agile design begins simply, evolves through tests and refactoring, and remains as clean as the team can economically keep it.

Common symptoms of deteriorating design include:

- **Rigidity:** one change forces many other changes.
- **Fragility:** changes break distant or conceptually unrelated behavior.
- **Immobility:** useful code cannot be reused without dragging in unwanted dependencies.
- **Viscosity:** doing the wrong thing is easier than following the intended design.
- **Needless complexity:** infrastructure or abstraction exists for anticipated rather than current needs.
- **Needless repetition:** concepts or structures are duplicated instead of represented once.
- **Opacity:** intent and consequences are difficult to understand.

Requirements change does not alone cause rot. Unmanaged dependencies turn change into widespread impact. Use principles to reshape those dependencies incrementally.

## Single-Responsibility Principle (SRP)

A module or class should have one reason to change, understood as responsibility to one cohesive policy or actor. Separate responsibilities when they vary for different reasons or at different times. Keep them together when separation would be speculative and no independent change pressure exists.

Diagnostic questions:

- Which stakeholders or policies can request changes here?
- Does a change in persistence, presentation, calculation, or workflow alter the same unit?
- Can each responsibility be named without using "and"?

## Open-Closed Principle (OCP)

Software entities should support relevant extension without requiring modification of stable policy. Abstraction is the primary mechanism: stable code depends on a contract while variable implementations sit behind it. Data-driven configuration can also close code against a known class of change.

Perfect closure is impossible. Choose the likely axis of change from evidence, permit the first change to teach the design when uncertainty is high, and add an extension point only where its complexity earns its cost.

## Liskov Substitution Principle (LSP)

Code using a base type must remain correct when given any valid subtype. Substitutability concerns behavior and contracts, not merely matching signatures.

- Preconditions may not be strengthened by a subtype.
- Postconditions and invariants promised by the base type must hold.
- Unsupported operations, surprising exceptions, type checks, or special-case branches often reveal a false hierarchy.
- Validity depends on the expectations of the client; it is not intrinsic to a class in isolation.

When a subtype cannot honor the contract, refactor the abstraction, split capabilities, use composition, or model the concepts separately rather than weakening client expectations.

## Dependency-Inversion Principle (DIP)

High-level policy should not depend directly on low-level volatile details. Both should depend on abstractions shaped by the policy's needs; implementation details implement those abstractions.

- Keep business rules independent from databases, frameworks, devices, and transport mechanisms.
- Place interfaces where the controlling policy can own them when practical.
- Inject details at composition boundaries.
- Dynamic polymorphism is one mechanism; functions, modules, protocols, or static polymorphism may fit the language better.

Invert dependencies where volatility, testing, or independent deployment justifies it. Do not wrap stable standard-library functionality without a concrete reason.

## Interface-Segregation Principle (ISP)

Clients should not be forced to depend on methods they do not use. Prefer interfaces organized around client roles instead of one broad provider interface.

- Different clients may view the same implementation through different narrow contracts.
- Split interfaces when clients change for different reasons or require disjoint capabilities.
- Delegation, adapters, or multiple implemented interfaces can separate views.
- Avoid proliferating tiny interfaces when all clients genuinely use and evolve with the full contract.

## Applying Principles Together

Start from a failing scenario or costly change. SRP identifies coupled change reasons; ISP narrows client dependencies; DIP reverses policy/detail ownership; OCP protects the resulting stable policy from a demonstrated variation; LSP checks that implementations honor the abstraction. Let tests enforce behavioral contracts and refactor in small steps.