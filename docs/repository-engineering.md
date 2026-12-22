# Repository Engineering

## Purpose

Optimize the repository as a unit of software development,
collaboration, verification, and long-term maintenance.

Repository Engineering is distinct from the domain engineering
of the software contained in the repository.

## Principles

- Prefer mature, independent tools over custom frameworks.
- Preserve clear boundaries between concerns.
- Keep the artifact footprint small and predictable.
- Prefer local, reviewable patches.
- Keep humans and AI agents on a common contribution protocol.
- Automate deterministic problems before delegating them to AI.
- Separate change proposals from adoption authority.
- Extract reusable patterns from actual experience.

## Component Inventory

| Component | Artifact | Intent |
|---|---|---|
| Git | .git/ | Versioned changes and history |
| mise | mise.toml | Development toolchain |
| just | justfile | Stable operation interface |
| GitHub CLI | mise.toml | Remote collaboration operations |
| EditorConfig | .editorconfig | Basic editing consistency |
| Agent instructions | AGENTS.md | Agent entry point |
| Contribution protocol | CONTRIBUTING.md | Shared collaboration rules |
| Issue Forms | .github/ISSUE_TEMPLATE/ | Bounded task definition |
| PR template | .github/pull_request_template.md | Change submission |
| Labeler | .github/labeler.yml | Observed change classification |
| CI | .github/workflows/ci.yml | Common verification entry point |
| Renovate | renovate.json | Dependency maintenance |
| ADR | docs/adr/ | Adopted decisions |
| Changelog | CHANGELOG.md | Consumer-visible evolution |

## Development Modes

Bootstrap mode permits direct maintainer changes.

Governed development introduces bounded Issues, independent
implementation sessions, Pull Requests, verification, and approval.

The maintainer explicitly determines when to activate governed
development.

## Consumption

The primary consumption mechanism is GitHub Template Repository.

Consumers own their generated repositories independently.

Partial adoption through direct file copying is supported
when the component's dependencies are understood.

Automatic synchronization and template migrations are not
currently supported.

## Operational Boundaries

- mise manages declared development tools.
- just exposes project operations.
- Git manages tracked changes.
- GitHub manages remote collaboration objects.
- GitHub Actions executes configured workflows.
- Renovate proposes dependency changes.
- Agents perform bounded semantic work.
- Maintainers determine adoption.

No component is intended to replace the responsibilities of
another component.

## Adoption and Side Effects

| Component | Activation | Effects |
|---|---|---|
| mise | mise install | Installs declared tools |
| just | Explicit invocation | Executes the selected recipe |
| Issue Forms | GitHub repository | Structures new Issues |
| CI | Push, PR, manual dispatch | Executes verification |
| Labeler | PR event | Updates PR labels |
| Renovate | App installation or runner | Creates dependency proposals |

## Deferred Components

- CODEOWNERS and domain-specific ownership
- Contribution Point enforcement
- Repository rulesets
- Language-specific verification
- Release automation
- Managed template updates
- Autonomous agent dispatch

Adopt these components only when their purpose and operational
requirements are understood.

## Evolution

Record significant repository engineering decisions as ADRs.

Prefer changes to existing artifacts over introducing new
artifact types.

Preserve the distinction between reusable mechanisms and
project-specific policies.