# XP and Planning

## Agile Foundation

Agile development responds to change by putting people, collaboration, working software, customer feedback, and frequent delivery ahead of process ceremony. Plans, tools, contracts, and documentation remain useful, but they support rather than replace feedback. Teams work best as collaborative, self-organizing groups; management shapes the environment, priorities, and constraints rather than treating people as interchangeable units.

## XP as a Feedback System

The practices reinforce one another:

- A customer representative keeps requirements and priorities connected to business value.
- User stories describe desired capabilities in customer language and remain negotiable until elaborated.
- Short cycles produce frequent planning, implementation, and feedback opportunities.
- Acceptance tests make story completion observable.
- Pair programming, collective ownership, coding standards, and continuous integration spread knowledge and reduce integration delay.
- TDD, simple design, and refactoring keep change affordable.
- Sustainable pace protects judgment and long-term throughput.
- Open workspace and a shared system metaphor can improve communication when they fit the team.

Removing one practice may weaken others. For example, collective ownership without tests and continuous integration raises change risk; rapid planning without acceptance feedback produces apparent rather than verified progress.

## Stories and Exploration

- Capture requirements as small, customer-valued stories rather than detailed speculative designs.
- Estimate enough to make a planning decision. Use a spike when technical uncertainty prevents a responsible estimate.
- Split work that is too large for the decision horizon; favor vertical slices that exercise the real system.
- Keep business priority with the customer or product owner and technical estimates with developers.
- Make acceptance evidence part of the story, not a later testing phase.

## Release Planning

1. Gather and clarify candidate stories.
2. Estimate their relative cost or use historical flow data where available.
3. Let business stakeholders order by value, urgency, risk, and learning.
4. Forecast a scope/date combination from actual capacity, clearly expressing uncertainty.
5. Replan as completed work and changed conditions provide evidence.

Scope, time, resources, and quality are not all freely adjustable. Keep quality and sustainable pace explicit; negotiate scope and timing rather than silently accumulating defects or overtime.

## Iteration Planning

1. Choose a coherent iteration goal and the highest-value stories that fit demonstrated capacity.
2. Break stories into concrete engineering tasks only as far as needed for coordination.
3. Developers select and estimate tasks; avoid assigning work as a managerial status mechanism.
4. Integrate continuously and expose progress through working, tested behavior.
5. At the halfway point or another early checkpoint, compare reality with the goal and adjust scope or approach.
6. End with accepted software and new planning evidence.

Velocity is a local planning observation, not a target. Inflating estimates can raise measured velocity without increasing delivered value. Prefer trends in completed value, cycle time, throughput, quality, and feedback latency.
