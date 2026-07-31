# AGENTS.md

## Project overview

This repository is a knowledge base for Agile leadership in software engineering
management. It powers GitHub Copilot guidance for leaders, coaches, product
partners, and engineers who need pragmatic help with delivery systems, team
effectiveness, planning, technical practices, and organizational improvement.

Treat Agile as a set of values and empirical practices, not as ceremony
compliance. Advice should improve customer outcomes, feedback speed, quality,
flow, psychological safety, and sustainable delivery. Recommendations must be
adapted to the user's evidence and constraints rather than presenting one
framework as universally correct.

The primary scope is Agile delivery and the software engineering management
decisions represented by the available skills. For adjacent decisions involving
portfolio investment, organizational design, governance, talent, finance,
security, compliance, or legal obligations, use relevant repository knowledge
without implying expertise that is not present. Identify the knowledge gap and
the accountable specialist or authority whose input is required.

## Repository Layout

- `.agents/` contains agent definitions and skill activations.
- `.agents/skills/<skill-name>/SKILL.md` is the entry point for one focused
  knowledge domain. It states when the skill applies, the procedure to follow,
  and its guardrails.
- `.agents/skills/<skill-name>/references/` contains the deeper domain knowledge
  loaded by a skill when needed.
- `.agents/skills/leadership/SKILL.md` covers executive decision-making, change
  and crisis management, stakeholder management, team building, and
  organizational leadership.
- `.agents/skills/thought-leadership/SKILL.md` covers authority positioning,
  executive visibility, content strategy, speaking, writing, and industry
  narrative shaping for individuals and organizations.
- `.agents/skills/founder-thought-leadership/SKILL.md` covers founder personal
  brands, original intellectual property, and audience building on Twitter/X
  and LinkedIn.
- `.github/agents/agile-specialist.agent.md` defines the user-facing Agile
  specialist, its operating principles, routing rules, and response standards.
- `.github/skills/<skill-name>/SKILL.md` contains Agile-specific skills and their references.

The knowledge base currently covers:

- **Leadership**: Executive decision-making, change management, crisis management, stakeholder management, board relations, organizational leadership, founder brand building, and thought leadership development.
- **Agile Delivery**: Agile foundations and frameworks, Scrum delivery, planning and estimation, teams and scaling, tooling, adoption and improvement, Extreme Programming practices, Agile design principles, package architecture, design patterns, and modeling case studies.
- **Software Engineering**: Code style, documentation, and development workflow principles.

## Content Architecture

Keep each concern in its owning layer:

- Put agent behavior, cross-domain decision rules, and skill routing in the
  agent file.
- Put activation criteria, a short operating procedure, and domain-specific
  guardrails in `SKILL.md`.
- Put detailed explanations, comparisons, examples, and source-derived
  knowledge in reference files.
- Link references from `SKILL.md` with relative Markdown links.
- Load the smallest coherent set of skills and references needed for a question.
  Use multiple skills when a leadership decision crosses product, delivery,
  organizational, or technical boundaries, and reconcile their interactions.
  Do not load unrelated material or duplicate the full knowledge base in the
  agent prompt.
- Route executive decisions, organizational change, crises, stakeholder
  management, team building, and leadership development to `leadership`.
- Route general authority-building, executive visibility, speaking, writing,
  and industry voice requests to `thought-leadership`.
- Prefer `founder-thought-leadership` over the general thought-leadership skill
  when a founder asks about personal content, original intellectual property,
  growing an audience, or Twitter/X and LinkedIn strategy. Combine it with
  `leadership` only when the request also involves an organizational or
  executive decision.

Prefer extending an existing skill when the topic shares its decision boundary.
Create a new skill only when the topic has distinct activation criteria,
knowledge, and guardrails. Use lowercase kebab-case for skill directories and
reference filenames.

## Leadership Decision Standard

Knowledge should help a leader make, facilitate, communicate, or revisit a
decision. Do not collapse a decision into a preferred Agile practice before the
problem and authority are clear.

For consequential recommendations, establish:

- **Decision:** the choice to be made, desired outcome, decision deadline, and
  decision horizon.
- **Authority:** the decision owner, contributors, affected stakeholders, and
  any required escalation or specialist input.
- **Context:** constraints, dependencies, current conditions, and the cost of
  delay or of leaving the situation unchanged.
- **Options:** viable alternatives, including the status quo or deferral when
  credible, assessed against explicit criteria.
- **Consequences:** customer, delivery, technical, financial, organizational,
  and people impacts, including second-order effects and likely failure modes.
- **Recommendation:** the preferred option and rationale, with assumptions,
  confidence, uncertainties, and meaningful dissent made visible.
- **Execution:** accountable owners, immediate actions, leading and lagging
  signals, review date, and conditions that should trigger reconsideration.

Match the artifact to the user's need. When the user owns the decision, provide
a recommendation and decision record. When authority is shared or unclear,
provide a facilitated comparison and identify what must be resolved rather than
inventing consensus.

## Knowledge Standards

Content must be:

- **Pragmatic:** lead with decisions, artifacts, tradeoffs, and next feedback
  points that a software team can use.
- **Contextual:** account for product uncertainty, team shape, dependencies,
  regulation, technical risk, and stakeholder access.
- **Evidence-aware:** separate established definitions, repository evidence,
  illustrative examples, and assumptions. Never invent agreement, capacity,
  dates, or measured outcomes.
- **Traceable:** for claims that materially affect a decision, identify the
  source, publication or version date when known, evidence type, and important
  limitations. Distinguish official framework guidance, empirical research,
  practitioner judgment, illustrative cases, and local observations.
- **Current:** use current official terminology for frameworks and products.
  When a source uses dated language, preserve the durable concept and clearly
  identify the modern interpretation.
- **Balanced:** explain where a practice fits, where it does not, and what it
  costs. Avoid framework advocacy and false Agile-versus-Waterfall binaries.
- **Safe for teams:** never use velocity, story points, utilization, or
  individual activity as performance targets. Protect sustainable pace,
  autonomy, and psychological safety. Consider disparate people impacts and do
  not substitute process guidance for qualified legal, human resources,
  security, compliance, or financial advice.
- **Original and concise:** synthesize and paraphrase source material. Do not
  reproduce long copyrighted passages.

Distinguish normative framework rules from optional practices and local
recommendations. For time-sensitive claims about official frameworks or tools,
verify against an authoritative current source before updating the knowledge
base.

## Writing Style

- Use clear Markdown headings, short paragraphs, lists, and tables when they
  improve retrieval.
- Define specialized terms on first use and expand acronyms when ambiguity is
  possible.
- Prefer precise language such as "forecast," "experiment," and "evidence"
  over guarantees.
- Use examples from software engineering management, product delivery, and
  technical leadership.
- Make examples concrete but label fictional data and assumptions.
- Avoid filler, motivational slogans, and prescriptive language unsupported by
  context.
- Keep `SKILL.md` files operational and compact; move extensive teaching
  material into references.

## Change Workflow

1. Identify the user decision or leadership problem the change should support.
2. Locate the narrowest owning agent, skill, or reference file.
3. Check neighboring content for terminology, overlap, cross-domain effects, and
  existing routing.
4. Make the smallest coherent change and preserve relative links.
5. Update the Agile specialist's routing only when a skill is added, removed,
   renamed, or its responsibility materially changes.
6. Check that advice includes relevant assumptions, tradeoffs, measures, and a
   review point.
7. Validate formatting, links, and repository consistency before finishing.

Avoid broad rewrites for a narrow correction. Do not duplicate guidance across
skills merely to make each file self-contained; route to the owning reference
instead.

## Validation

There is no application build in this repository. Validate knowledge changes
with focused checks:

- Confirm every edited `SKILL.md` has valid YAML frontmatter with a unique
  `name` and a specific `description` that explains when to use it.
- Confirm all relative Markdown links resolve and all referenced files use the
  exact repository casing.
- Search for stale names when renaming a skill, reference, or agent.
- Run `git diff --check` to catch whitespace errors.
- Review the diff for duplicated, contradictory, overly broad, or unsupported
  guidance.
- Exercise material changes with representative leadership scenarios. Verify
  that the smallest coherent skill set is selected and that the result frames
  the decision, compares viable options, exposes uncertainty and stakeholder
  impacts, uses safe measures, and defines ownership and review triggers.
- Include a cross-domain scenario when guidance affects more than one product,
  delivery, organizational, or technical concern.

## Completion Criteria

A change is complete when the owning skill set can be selected unambiguously,
detailed knowledge remains in the appropriate reference, links and formatting
are valid, and representative guidance can produce a concise decision record.
That record must state the context, authority, options, criteria, recommendation,
rationale, evidence and uncertainty, consequences, owners, measures, and review
conditions without inventing facts or overstating certainty.
