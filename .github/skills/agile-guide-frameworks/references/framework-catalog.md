# Framework Catalog

Agile is a family of adaptive approaches rather than one process. Framework selection should reflect the product, demand pattern, team, and organizational culture.

## Scrum

Scrum uses bounded Sprints to create a usable Increment and inspect progress toward a Product Goal. Its accountabilities are Product Owner, Scrum Master, and Developers. Its core events include the Sprint, Sprint Planning, Daily Scrum, Sprint Review, and Sprint Retrospective. Its artifacts are Product Backlog, Sprint Backlog, and Increment.

Use Scrum when a stable, cross-functional product team benefits from a regular planning, delivery, review, and improvement cadence.

## Kanban

Kanban manages work as a continuous flow rather than fixed iterations:

- Visualize work and workflow states on a board.
- Make entry, exit, priority, and service policies explicit.
- Limit work in progress to reduce overload and expose bottlenecks.
- Manage flow using cycle time, throughput, blocked time, and work-item age.
- Finish work before starting more and improve the constraint at the system level.

A simple board may use To Do, In Progress, and Done, with each item represented by a card. Real workflows should model the actual delivery stages and policies. Use Kanban when demand is continuous, arrival is unpredictable, or flow control matters more than a fixed cadence.

## Lean Software Development

Lean adapts ideas from lean manufacturing to product development:

- Eliminate waste such as unnecessary features, waiting, handoffs, excess inventory, rework, and defects.
- Build quality into every stage with automation, testing, and continuous integration.
- Deliver small changes quickly to accelerate feedback.
- Empower teams to organize work and improve the system.
- Use value-stream mapping to reveal delays and waste from idea to delivery.
- Use Kanban-style visualization and work limits to improve flow.

## Extreme Programming

XP emphasizes technical excellence, simplicity, and rapid feedback. Common practices include pair programming, test-driven development, continuous integration, collective ownership, refactoring, and frequent releases. Use XP practices when quality, integration, and change cost are central risks.

## Feature-Driven Development

FDD is a model-driven, short-iteration approach organized around designing and building small, business-valued features. It may fit domains where a feature model and domain-oriented planning provide useful coordination.

## Dynamic Systems Development Method

DSDM is a broader project-delivery method that emphasizes active user involvement, frequent delivery, business fitness, and delivering within time and budget constraints.

## Crystal

Crystal is a family of methods that adapts process rigor to team size, system criticality, and local needs. Its central lesson is that the process should fit the people and project instead of imposing one fixed practice set.

## Selection Heuristics

| Condition | Useful starting point |
|---|---|
| Stable product team and useful review rhythm | Scrum |
| Continuous or interrupt-driven work | Kanban |
| Quality and change cost dominate risk | XP practices |
| End-to-end delay and waste are unclear | Lean value-stream analysis |
| Multiple teams need coordination | Add only the minimum scaling mechanisms required |

Reassess the choice using customer outcomes, feedback latency, quality, predictability, work age, blocked work, and team health.
