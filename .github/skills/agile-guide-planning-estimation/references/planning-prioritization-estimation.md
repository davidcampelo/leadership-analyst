# Planning, Prioritization, and Estimation

Agile planning is iterative and adaptive. It breaks high-level goals into small increments, makes uncertainty visible, and revises forecasts as delivery and feedback provide evidence.

## Release Planning

Release planning connects a product outcome to likely increments across multiple Sprints or flow intervals:

1. Define users, desired outcomes, constraints, and success evidence with stakeholders.
2. Translate goals into capabilities, experiments, or features.
3. Order work by value, urgency, risk reduction, learning, dependencies, and effort.
4. Forecast a range using actual capacity and historical delivery evidence.
5. Replan as feedback, scope, or conditions change.

A roadmap should show outcomes and options rather than turn uncertain feature forecasts into fixed promises.

## User Stories and INVEST

A user story may use: "As a [user], I want [capability], so that [outcome]." Use the format only when it improves shared understanding. Include context, observable acceptance criteria, dependencies, risks, and open questions as needed.

INVEST asks whether a story is:

- **Independent:** Can be delivered with minimal coupling to other stories.
- **Negotiable:** Invites conversation rather than acting as a frozen specification.
- **Valuable:** Produces a user, customer, risk, or learning outcome.
- **Estimable:** Is understood enough to forecast.
- **Small:** Fits comfortably within the intended feedback interval.
- **Testable:** Has observable evidence of completion and value.

Split oversized work vertically so each slice crosses the necessary layers and yields usable behavior.

## Prioritization

- **MoSCoW:** Classify items as Must, Should, Could, or Won't for a stated time horizon. Limit Must items aggressively.
- **Value versus complexity:** Favor high-value, lower-complexity items while accounting for risk and dependencies.
- **Kano model:** Separate basic expectations, performance attributes, and potential delighters.
- **Ordered backlog:** Rank every near-term item explicitly; avoid large groups with the same priority.

Backlog refinement is ongoing collaboration to remove stale items, split work, clarify evidence, identify dependencies, and maintain enough ready options without creating excessive inventory.

## Relative Estimation

Story points express relative size based on effort, complexity, uncertainty, and risk. Establish a reference item and compare other items to it. Points are team-local and should not be converted mechanically into hours.

### Planning Poker

1. Product Owner or requester explains the item and intended outcome.
2. Team members ask questions, then select estimates independently, often from a Fibonacci-like scale.
3. Reveal estimates simultaneously.
4. Highest and lowest estimators explain assumptions.
5. Clarify or split the item, then estimate again until the team has sufficient shared understanding.

Consensus is useful, but the conversation and exposed uncertainty matter more than a precise number.

### T-Shirt Sizing

Use sizes such as S, M, L, and XL for quick, coarse comparison, especially early in discovery or with stakeholders unfamiliar with points. Define reference examples and split items too large or uncertain to compare meaningfully.

### Affinity Estimation

For many items, participants silently group work by relative size, discuss outliers, assign size bands, and revisit ambiguous items. This is faster but less detailed than estimating each item separately.

## Sprint Planning and Forecasting

- Define one coherent Sprint Goal.
- Consider team availability, holidays, support load, dependencies, quality work, and unfinished work.
- Use historical throughput or velocity only as a planning input.
- Select the highest-value work that supports the goal and can meet the Definition of Done.
- Break selected items into actionable tasks when that helps coordination; tasks need not all be defined up front.
- Reserve capacity for unplanned work when history supports it.

## Tracking and Adaptation

- **Burndown chart:** Shows remaining work over time. Scope changes and late status updates can distort it.
- **Kanban board:** Shows workflow, WIP, blocked items, and bottlenecks.
- **Cycle time and throughput:** Support probabilistic forecasting when item definitions are reasonably consistent.
- **Work-item age:** Reveals current items at risk before they finish.

Adapt scope or sequencing when work is more complex than expected, but protect the goal and quality. Do not normalize carrying partially done work indefinitely.
