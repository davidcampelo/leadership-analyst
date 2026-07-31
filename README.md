# Leadership Analyst KB

Welcome to the Agile Leadership knowledge base for software engineering management. This repository powers pragmatic GitHub Copilot guidance for leaders, coaches, product partners, and software engineers.

## What is this?

This repository houses structured expertise in Agile delivery and software engineering leadership decisions. Rather than prescribing a one-size-fits-all framework, this knowledge base helps leaders frame problems, evaluate options, check constraints, and execute defensible decisions.

## How to use this with Copilot

The knowledge base is organized as a VS Code agent customization. When you ask Copilot-chat questions about Agile engineering leadership, the system dynamically activates specialized skills and reference documents.

Key documentation files:

- [AGENTS.md](AGENTS.md) – The core instruction set defining the repository layout, content architecture, writing style guides, and leadership decision standards.
- [.github/agents/agile-specialist.agent.md](.github/agents/agile-specialist.agent.md) – The definition and operating principles of our user-facing Agile Specialist agent.

## Repository Structure

The folder structure is organized under the following schema:

- `.agents/` — Agent definitions and skill activations.
- `.agents/skills/` — Scoped, topic-specific custom skills organized by domain.
  - Each skill has a `SKILL.md` file that acts as its main entry point and activation criteria.
  - Subfolders named `references/` contain deeper domain knowledge, comparisons, or case studies.
- `.github/skills/` — Additional Agile software delivery skills (design patterns, principles, frameworks, practices, adoption, tools, case studies, and package architecture).

## Available Skills

### Leadership & Executive Skills

- [leadership](.agents/skills/leadership/SKILL.md) — Executive decision-making, change management, crisis management, stakeholder management, board relations, team building, and organizational leadership.
- [founder-thought-leadership](.agents/skills/founder-thought-leadership/SKILL.md) — Founder-specific personal brand, original idea development, and audience growth on X and LinkedIn.
- [thought-leadership](.agents/skills/thought-leadership/SKILL.md) — Individual or company authority building through positioning, content strategy, speaking, executive visibility, and industry narrative shaping.

### Software Engineering Skills

- [software-engineer](.agents/skills/software-engineer/SKILL.md) — Core software engineering principles for code style, documentation, and development workflow.

### Agile Delivery Skills (in `.github/skills/`)

- Agile foundations, frameworks, Scrum delivery, planning and estimation, teams and scaling, tooling, adoption and improvement, Extreme Programming practices, Agile design principles, package architecture, design patterns, and modeling case studies.

For detailed guidelines on contributing, updating existing skills, or following our leadership and validation standards, please read [AGENTS.md](AGENTS.md).
