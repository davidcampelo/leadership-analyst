# Behavioral Patterns

## Command

Represent a request as an object or callable so invocation is decoupled from the action. Commands support queues, transactions, logging, composition, retries, scheduling, and undo when inverse state is captured. Use a direct function when no identity, lifecycle, or composition is needed.

## Active Object

Separate method invocation from execution by queuing command-like work for a scheduler or worker. It can serialize access and control concurrency. Define queue bounds, cancellation, ordering, failures, shutdown, and backpressure; modern actors, executors, or event loops may already provide the mechanism.

## Template Method

Put an invariant algorithm in a base operation and delegate selected steps to subclasses. It is useful when the skeleton is genuinely stable. Inheritance tightly couples variations to the base and can create fragile hooks, so keep hooks few and contracts explicit.

## Strategy

Encapsulate a replaceable algorithm behind a contract and delegate to it. Choose Strategy when the whole algorithm varies independently or must change at runtime. A function value may replace a strategy class in languages that support it.

Template Method varies steps through inheritance; Strategy varies behavior through composition. Prefer composition when independent testing, runtime selection, or avoiding hierarchy coupling matters.

## Mediator

Centralize collaboration rules among peers so they do not all know one another. This reduces a web of dependencies but risks creating an oversized coordinator. Keep domain responsibilities in participants and reserve the mediator for interaction policy.

## Observer

Publish state changes to interested subscribers without the subject depending on concrete observers. Define subscription lifetime, event ordering, synchronous versus asynchronous delivery, reentrancy, error isolation, and duplicate or missed events. Observer helps OCP and DIP when event ownership is clear, but opaque event chains can make control flow hard to trace.

## Visitor and Acyclic Visitor

Visitor places operations outside a stable object structure using double dispatch. It is effective when element types change rarely but new operations are common. Adding an element type touches visitors, and visitors may need broad access to element state.

Acyclic Visitor splits visitor capabilities so concrete visitors implement only supported element contracts, reducing recompilation and dependency impact at the cost of more interfaces and possible runtime dispatch checks. Use it when visitor dependency cycles or optional operations are a demonstrated problem.

## Decorator

Wrap an object with the same interface to add behavior compositionally. It supports layered responsibilities without subclass explosion. Preserve the wrapped contract, define ordering, and consider identity, equality, serialization, and debugging through multiple wrappers.

## Extension Object

Attach optional role-specific extension interfaces to a stable core object. This allows new services without changing the core interface, but adds discovery and lifecycle complexity. Use when extensions vary independently and clients can tolerate capability lookup.

## State

Represent state-dependent behavior with state objects when transitions and behavior have become tangled in conditionals. State can localize transitions or let a context coordinate them. For small machines, an enum and switch or table is often clearer. For complex or safety-critical machines, explicit transition tables or generated state-machine tooling can expose completeness and invalid transitions.

## Taskmaster

Coordinate a stable processing or delivery workflow while delegating variable steps to specialized components. It resembles a high-level orchestration policy built from Template Method and collaborators. Keep business workflow visible and details replaceable; avoid a coordinator that absorbs every domain rule.
