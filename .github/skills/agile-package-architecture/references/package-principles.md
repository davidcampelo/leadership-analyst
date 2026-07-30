# Package and Component Principles

Package design balances cohesion, reuse, release management, change containment, and dependency stability. The useful boundary is contextual: in modern systems, apply these ideas to modules, libraries, components, services, or other independently meaningful units.

## Cohesion Principles

### Reuse-Release Equivalence Principle (REP)

The granule of reuse is the granule of release. Reusable code needs a coherent version, release notes or compatibility contract, and a way for consumers to choose when to adopt change. Random utility collections are weak release units because they lack a shared purpose and evolution policy.

### Common-Reuse Principle (CRP)

Classes or modules reused together should be grouped together; consumers should not depend on things they do not use. A dependency on a package is a dependency on its release cadence and potential changes. Separate unrelated capabilities so consumers are not forced into unnecessary coupling.

CRP is ISP at package scale.

### Common-Closure Principle (CCP)

Group things that change together for the same reasons. A requirement change should ideally affect one package rather than scatter edits across many. This reduces release and validation impact.

CCP is SRP at package scale.

### Balancing Cohesion

REP and CRP tend to make packages smaller and focused around reuse; CCP may group more implementation around a shared change axis. Early in a product, minimizing change scatter may dominate. Mature reusable libraries may prioritize release and consumer boundaries. Rebalance as evidence changes.

## Coupling Principles

### Acyclic-Dependencies Principle (ADP)

The package dependency graph should contain no cycles. Cycles make independent build, test, release, and ownership difficult because all members effectively become one unit.

Break a cycle by:

- applying dependency inversion and moving an interface toward the policy that needs it,
- extracting a new package containing shared stable abstractions or data, or
- reconsidering whether the cyclic units are really one cohesive component.

Avoid a broad shared package that becomes an uncontrolled dependency sink.

### Stable-Dependencies Principle (SDP)

Depend in the direction of stability. A frequently changing component should not be burdened with dependents that make change expensive. High-level policies are usually more stable than implementation details, so dependencies should point from details toward policy abstractions.

Stability means resistance to change due to incoming dependencies, not code quality or update frequency. A component with many dependents is responsible to them and therefore hard to change.

### Stable-Abstractions Principle (SAP)

A component should be as abstract as it is stable. Highly stable components need abstractions that let them be extended without modification. Highly concrete components should be relatively easy to change. Avoid stable, concrete components that are painful to extend and abstract, unstable components that carry abstraction without useful policy.

SAP relates DIP and OCP to package scale.
