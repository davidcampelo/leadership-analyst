# Use Cases and UML

## Use Cases

Use cases describe goal-directed interactions between actors and the system. They clarify behavior without committing prematurely to implementation structure.

For each use case, capture only what helps the next decision:

- actor and goal,
- trigger and relevant preconditions,
- main success flow,
- meaningful alternatives and failures,
- externally observable result or postcondition,
- unresolved business rules and quality constraints.

Keep UI gestures and technical mechanisms out unless they are requirements. Use cases can seed acceptance tests and release slices, but not every story needs a formal use-case document.

## Domain Models

A domain model identifies concepts, responsibilities, relationships, and rules in the problem space. It is not automatically a database schema or class design. Begin with language used by stakeholders, test concepts against use cases, and revise as behavior exposes missing or false abstractions.

Avoid noun harvesting that creates an anemic catalog of entities. Model behavior and invariants where the domain owns them. Keep persistence and delivery concerns outside unless they are intrinsic to the domain.

## UML as a Communication Tool

Use the smallest subset of UML that communicates the point:

- **Class diagrams:** types, responsibilities, important relationships, multiplicity, inheritance, realization, and dependency.
- **Object diagrams:** concrete snapshots useful for examples and test fixtures.
- **Sequence diagrams:** collaboration order, message flow, ownership, and where abstractions belong.
- **State diagrams:** states, events, guards, transitions, and actions for stateful behavior.
- **Use-case diagrams:** system boundary and actor-goal overview; pair them with textual behavior when detail matters.

Omit obvious accessors, complete field lists, and exhaustive notation when they obscure the design question. Label conceptual diagrams so readers do not mistake them for implemented structure.

## Abstract Classes and Interfaces in Interaction Models

Sequence diagrams can expose dependency inversion: show a high-level collaborator sending a message to an abstraction, with concrete details supplied at composition time. This often communicates ownership and dynamic behavior more clearly than a static class diagram alone.

## Real-Time and Protocol Modeling

For interrupt-driven, embedded, or concurrent systems, make event sources, timing constraints, queues, state transitions, and synchronization assumptions explicit. Separate interrupt capture from policy processing where possible. Model protocol states and invalid transitions, then verify them with tests, simulation, or generated state-machine checks.

## Modeling Loop

1. Select one use case or failure scenario.
2. Sketch actors and domain concepts.
3. Walk the interaction in a sequence or state model.
4. Identify responsibilities and dependency direction.
5. implement a thin tested path.
6. Revise or discard the model based on the code and tests.
