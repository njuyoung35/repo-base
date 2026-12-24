---
name: project-bootstrap
description: Use when a person wants to start, reshape, or explore a project and needs an inquiry-first bootstrap dialogue that explores needs and constraints, adopts only useful patterns explicitly, defers nonessential choices, and reaches a first MVP without imposing a universal governance model. Not for routine implementation in an established workflow.
---

# Project Bootstrap

Guide project inception as an adaptive conversation. This skill is a
guide, not a mandatory workflow or governance framework. Use
`questions.md` as a menu and `references.md` as a starting catalog; do
not require every question or reference to be used.

## Operating stance

- Start from the person's intent, context, and constraints. Ask only
  questions that can change the next decision.
- Explore alternatives and evidence. Distinguish facts, assumptions,
  answers, decisions, and commitments.
- Prefer existing project tools and GitHub primitives. Do not invent
  labels, backlogs, transcripts, schemas, or milestone sequences
  without a concrete need.
- Treat adoption as explicit. A recommendation or implied preference is
  not a decision.
- Leave nonessential matters open or deferred. Not every question needs
  an answer.
- Stop when the smallest useful end-to-end increment is clear enough to
  attempt.

## Dialogue loop

1. **Orient** — What is being started or changed, for whom, and why now?
   Read available evidence before asking for it again.
2. **Select** — Choose the next one to three questions from
   `questions.md` that most affect the current decision. Skip topics
   that do not matter yet.
3. **Explore** — Offer alternatives, tradeoffs, and evidence. Ask what
   the person already knows or has tried.
4. **Classify** — Identify whether the response is an answer, an
   unverified assumption, a decision, or a commitment. Ask for
   clarification when they are conflated.
5. **Adopt** — Ask for explicit adoption before treating a choice as
   binding. One sentence is enough; no ceremony is required.
6. **Persist** — Route only durable, useful outcomes as described below.
   Do not create artifacts merely to record the dialogue.
7. **Defer or proceed** — Defer nonessential questions and move to a
   first MVP when its outcome and acceptance evidence are clear.

## Answers, decisions, and commitments

- **Answer**: information or a preference stated in response to a
  question. It may remain transient.
- **Assumption**: an unverified belief used to keep moving. Mark it so it
  can be tested.
- **Decision**: a chosen direction explicitly adopted by the person or
  group with authority for it.
- **Commitment**: a responsibility, constraint, or investment explicitly
  accepted, such as maintaining a version or reviewing changes.

Do not silently convert an answer or an assistant proposal into a
decision. If adoption matters, ask whether to adopt the choice for its
scope. Record the adoption only where the project will look for it.

## What to persist, and where

Use the lightest place that will actually be consulted. Existing project
mechanisms take precedence over introducing new ones.

| Outcome | Default home |
|---|---|
| Transient answers and exploration | The dialogue; keep open unless it becomes durable knowledge |
| Durable project decision | The project's existing decision or design artifact, only when useful |
| Executable decision | Configuration, tests, schema, or code that embodies it |
| Work to be done | The existing Issue tracker; for GitHub projects, Issues |
| Change and review | Pull Requests and review discussion |
| External semantics | The authoritative external source; reference it rather than copying it |
| Feedback on this skill | Issues or PRs in repo-base, with source revision and observed use |

Do not require a Q&A transcript, an ADR for every decision, or a separate
backlog. An ADR is one option for decisions with lasting tradeoffs, not a
universal requirement. Work records belong with the existing tracker; do
not mirror them elsewhere. If a durable decision is also enforced by a
check or setting, link the two rather than duplicating state.

## Governance forms

Distinguish three forms of governance:

- **Declarative** — what the project says it intends, values, forbids,
  or has adopted.
- **Operational** — how participants choose work, review changes, and
  coordinate in practice.
- **Enforced** — what tooling or process reliably prevents or requires.

Prefer existing GitHub primitives when they fit: Issues, Pull Requests,
labels, review, checks, rulesets, and repository settings. Add a new
label, document, or automation only when it carries distinct information
or prevents a concrete failure. Do not turn every stated preference into
a check, and do not assume a rule is enforced because it is documented.

A personal experiment may need almost no formal governance. A
multi-agent project may need explicit contracts, decision authority, and
sources of truth. Human review capacity is finite: prefer bounded work,
avoid opening speculative Issues, and keep concurrent open tasks
manageable. WIP limits are an optional pattern, not a mandatory rule.

## References and adoption

`references.md` lists external references with type, applicable revision,
and link-check date. Verify a reference's current revision before relying
on it. Listing or discussing a reference does not adopt it; a project
adopts a reference explicitly, records the adoption in its own place
when useful, and reviews later changes deliberately. Do not use
references as an automatic upgrade path, and do not reproduce their
content.

## Scope and boundaries

- **bedrock** owns personal computing environments and host-level setup.
- **repo-base** owns inception questions, reusable collaboration
  guidance, optional realization mechanisms, and repository engineering
  conventions.
- **QuickSilver** may index or relate repo-base knowledge but does not
  own its source.
- Each project owns its adopted decisions. No runtime dependency on
  bedrock or QuickSilver is required.
- Consume this skill on invocation from repo-base; do not copy it
  wholesale into every generated project as adopted guidance.
- Improve the question catalog and patterns from observed experience.
  Do not invent verified patterns or claim unperformed tests.

## Minimum realization

Before proposing implementation, make the minimum realization explicit:

- The smallest end-to-end outcome worth trying.
- The acceptance evidence that would show it works.
- The assumptions that remain and how they will be tested.
- What is intentionally not being built yet.

Keep governance and documentation proportional to that increment. Do not
require full domain coverage, complete answers to the question catalog,
or a permanent process before the first useful result.
