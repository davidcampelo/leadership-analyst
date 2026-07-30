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
- `.github/agents/` — Definitions of individual customized assistants.
- `.github/skills/` — Scoped, topic-specific custom skills (such as agile-design-patterns or agile-guide-adoption-improvement).
  - Each skill has a `SKILL.md` file that acts as its main entry point and activation criteria.
  - Subfolders named `references/` contain deeper domain knowledge, comparisons, or case studies.

For detailed guidelines on contributing, updating existing skills, or following our leadership and validation standards, please read [AGENTS.md](AGENTS.md).
