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

## Ecosystem Boundary

bedrock manages personal computing environments, preferred tools,
shell configuration, dotfiles, and host-level setup.

repo-base manages project-level tool declarations, operations,
collaboration, verification, and maintenance.

A project generated from repo-base must remain usable without
bedrock or a specific agent harness.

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
| Labeler definitions | .github/labeler.yml | Path-based change classification |
| Labeler workflow | .github/workflows/labeler.yml | Applies labels to same-repository PRs |
| CI | .github/workflows/ci.yml | Toolchain and repository verification |
| Renovate | renovate.json | Dependency maintenance |
| ADR | docs/adr/ | Adopted decisions |
| Changelog | CHANGELOG.md | Consumer-visible evolution |

## Development Modes

Bootstrap mode permitted direct maintainer changes during initial
construction.

Governed development introduces bounded Issues, independent
implementation sessions, Pull Requests, verification, and approval.

Governed development is active in repo-base as of 2026-12-24,
approved by the maintainer in Issue #3. Activation requires explicit
maintainer approval recorded in this document. A generated repository
starts in bootstrap mode until its maintainer records activation.

## Verification

`mise exec -- just doctor` verifies the declared development tools
and reports missing or mismatched project tools.

`mise exec -- just check` runs:

- `just --fmt --check` for `justfile` formatting.
- `actionlint` for GitHub Actions workflow syntax and semantics.

CI installs the declared toolchain and runs both commands for pushes
to `main`, pull requests, and manual dispatch.

Current checks do not validate:

- GitHub Issue Forms or the pull request template
- `renovate.json` schema or preset behavior
- `.github/labeler.yml` matching semantics
- documentation content or links
- language-specific behavior added by consumers

Only `just setup` (`mise install`) mutates the development environment.
`doctor` and `check` are diagnostic.

## Pull Request Labeling

`.github/labeler.yml` defines path-based labels.
`.github/workflows/labeler.yml` applies them on pull request events.

The workflow uses `pull_request` and runs only when the pull request
head is in the same repository. Fork pull requests are skipped because
their token is read-only; `pull_request_target` and privileged Actions
event policies are not used.

Permissions are `contents: read` and `pull-requests: write`. The
canonical labels listed in `.github/labeler.yml` are provisioned in
repo-base:

- `area:docs`
- `area:tooling`
- `area:automation`
- `area:governance`

Consumers adopting the labeler must provision these labels in their
own repositories before use. If one is missing, the action may create
it with default metadata; maintainers own label colors and
descriptions.

## Consumption

The primary consumption mechanism is GitHub Template Repository.

Consumers own their generated repositories independently.

Partial adoption through direct file copying is supported
when the component's dependencies are understood.

Automatic synchronization and template migrations are not
currently supported.

### Snapshot Provenance

Consumers should record the source repository and the exact revision
of the snapshot they adopted, for example:

```text
Source: https://github.com/njuyoung35/repo-base
Revision: <commit SHA>
```

The recorded revision identifies the foundation snapshot used. Later
changes in repo-base are not automatically propagated.

### Consumer Feedback

Consumers report defects, improvements, and experience-driven
proposals through GitHub Issues or Pull Requests in repo-base. A
report should include the source repository, the snapshot revision,
the affected component, and the observed behavior.

Feedback is a proposal; adoption remains a maintainer decision.

## Operational Boundaries

- mise manages declared development tools.
- just exposes project operations.
- Git manages tracked changes.
- GitHub manages remote collaboration objects.
- GitHub Actions executes configured workflows.
- Labeler applies configured labels to same-repository PRs.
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
| Issue Forms | GitHub repository | Structures bounded Issues |
| CI | Push, PR, manual dispatch | Installs tools and runs doctor and check |
| Labeler | Same-repository PR event | Updates PR labels |
| Renovate | App installation or runner | Creates dependency proposals |

## Deferred Components

- CODEOWNERS and domain-specific ownership
- Contribution Point enforcement
- Repository rulesets
- Language-specific verification
- Fork PR labeling without a privileged event policy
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
