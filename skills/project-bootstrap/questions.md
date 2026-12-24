# Bootstrap Questions

A menu of questions, not a checklist, maturity model, architecture, or
required sequence. Ask only questions that change the next decision.
Skip topics that do not matter yet. A personal experiment may need only
purpose, work definition, and minimum realization; a multi-agent project
may need roles, contracts, sources of truth, and observation sooner.

## Purpose

- What outcome makes this project worthwhile, and for whom?
- What would make it successful, and what is explicitly out of scope?
- What happens if it is deferred or not done?

## Scale and actors

- Who uses or operates this now and near-term? Humans, agents, or both?
- What scale, load, or failure would actually matter soon?
- Who carries the maintenance, review, and support load?

## Topology

- What are the main components or services, and where are the trust and
  deployment boundaries?
- What can run locally, and what must be remote or distributed?
- Which parts can change independently, and which should stay together?

## Objects

- What core entities or artifacts does the project create, store, or
  transform?
- What lifecycle states do they have, and who owns them?
- Which objects are durable, and which are derived or temporary?

## Identity and references

- How are objects and actors identified: names, IDs, URLs, credentials?
- Who may read, write, or delegate access, and how are credentials
  handled?
- How are external references resolved, renamed, or protected from
  collision?

## Sources of truth

- Which system or artifact is authoritative for each important fact?
- What copies, caches, or reports are derived, and how are conflicts
  resolved?
- Who can change the authoritative source, and how is the change
  reviewed?

## Invariants

- What must always remain true, and what breaks when it does not?
- How would a violation be detected, and how should the system recover?
- Which invariants should be enforced by code or checks rather than
  convention?

## Contracts

- What interfaces do actors or components rely on: inputs, outputs,
  errors, timeouts?
- What compatibility promises matter, and how are breaking changes
  handled?
- Which contracts are internal, and which are public or external?

## Work definition

- What counts as one unit of work, and what does "done" mean?
- What evidence must accompany completion: tests, demonstration,
  review, measurement?
- What dependencies or ordering constraints exist, and what can wait?

## Roles and authority

- Who decides, approves, reviews, and owns each kind of change?
- What may be delegated to an agent or contributor, and what must be
  confirmed?
- How are disagreements or emergencies escalated?

## Workflow

- How does an idea become a change: branch, review, merge, release, or
  something simpler?
- Which checks or reviews are required, and which are optional?
- Where do WIP limits, batching, or human review capacity matter?

## Observation and memory

- What needs to be observable: logs, metrics, tests, audit trail? Who
  reads it?
- What must persist across sessions or people: decisions, runbooks,
  assumptions, measurements? Where?
- What should expire, remain private, or not be recorded?

## Evolution

- What triggers change: new users, scale, failure, cost, or new
  evidence?
- How are versions, migrations, rollbacks, and deprecations handled when
  they become necessary?
- Which references or adopted patterns need deliberate review rather
  than automatic updates?

## Minimum realization

- What is the smallest end-to-end outcome worth trying now?
- What acceptance evidence would show that it works?
- What is explicitly deferred, and which assumptions will be tested
  first?
