# Structural and Boundary Patterns

## Facade

Provide a simpler, use-case-oriented entry point to a complex subsystem. A facade reduces client knowledge without necessarily hiding all lower-level interfaces. It should express stable client needs rather than merely forward every subsystem method.

## Composite

Treat individual objects and compositions uniformly through one contract. It fits recursive part-whole structures and command groups. Decide whether unsupported child operations belong in the common interface, a narrower role, or only composite nodes; uniformity should not violate substitutability.

## Abstract Server

Let a client own an abstraction for a service it needs while implementations provide the details. This applies DIP and makes interface ownership follow policy. It is especially useful across architectural boundaries where a high-level module must not import a low-level provider.

## Adapter

Translate one existing interface into the interface a client expects. Use object composition for flexibility; class inheritance only where language constraints and ownership make it appropriate. Keep semantic conversion explicit: matching method signatures does not guarantee matching contracts.

## Bridge

Separate an abstraction from its implementation so both dimensions can vary independently. Bridge is justified when there are two real axes of change; otherwise it can be needless indirection. Adapter typically reconciles existing incompatible interfaces, while Bridge is an intentional design of independent variation.

## Proxy

Stand in for another object to control access, location, loading, caching, security, transactions, or communication. A proxy should preserve the expected contract while making latency, partial failure, and lifecycle differences explicit. A remote call is not behaviorally identical to an in-process call even if the interface matches.

## Stairway to Heaven

Separate an application-facing persistent interface from an implementation hierarchy that handles database or middleware details, often with an abstract boundary between them. The intent is to keep persistence policy and third-party APIs from leaking into domain code. In current systems this often appears as repositories, ports and adapters, data mappers, or anti-corruption layers.

## Managing Third-Party APIs

- Do not spread vendor types and calls throughout policy code.
- Define the narrow capability the application needs.
- Translate vendor errors, data, and lifecycle semantics at one boundary.
- Test the application against the boundary and separately contract-test the real integration.
- Avoid wrapping an API one-for-one; that preserves its shape while adding no isolation.

## Framework Design

Frameworks encode stable control flow and expose variation points. Build one from multiple proven applications or genuinely recurring needs, not from a single speculative generalization. Keep the framework dependent on stable abstractions, minimize required hooks, and verify it with representative consumers. Application code should supply policies without inheriting accidental framework complexity.
