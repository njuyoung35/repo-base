# repo-base

A reusable foundation for software repositories and inquiry-first
project inception.

Executable configurations, documented conventions, composable
automation, and an adaptive bootstrap skill.

## Purpose

Provide a minimal, inspectable, and reusable foundation for human and
AI contributors.

repo-base supports two complementary modes:

- **Project inception** — use the inquiry-first bootstrap skill to
  explore needs, adopt only useful patterns, and reach a minimum first
  MVP.
- **Snapshot foundation** — create an independent repository from the
  template or copy its files.

The repository foundation is snapshot-first and flat. It has no dependency
on bedrock, QuickSilver, or a specific agent harness.

## Project Bootstrap Skill

The inception skill lives in `skills/project-bootstrap/`:

- [SKILL.md](skills/project-bootstrap/SKILL.md) — adaptive dialogue,
  explicit adoption, deferral, and transition to a first MVP.
- [questions.md](skills/project-bootstrap/questions.md) — optional
  question catalog from purpose through minimum realization.
- [references.md](skills/project-bootstrap/references.md) — checked
  external references with applicability and adoption notes.

Consume the skill on invocation; do not copy it wholesale into every
generated project as adopted guidance. It is a guide, not a mandatory
governance model or milestone sequence. Projects own their adopted
decisions. Snapshot provenance and independent template consumption
remain supported.

## Template Initialization

Use this repository as a GitHub template, or copy its files into an
existing project when their dependencies are understood.

1. Record the source snapshot and the exact revision you adopted:

   ```text
   Source: https://github.com/njuyoung35/repo-base
   Revision: <commit SHA>
   ```

2. Review and replace repository-specific content:
   - `README.md` (this file)
   - `CHANGELOG.md`
   - `docs/adr/0001-repository-foundation.md`
   - repo-base references and activation status in `docs/repository-engineering.md`
   - `skills/project-bootstrap/` (optional guidance; invoke from
     repo-base or remove if not wanted)

3. Install mise, then verify the declared toolchain:

   ```sh
   mise install
   mise exec -- just doctor
   mise exec -- just check
   ```

4. Provision the canonical labels. GitHub template repositories copy
   files, not labels. Authenticate the GitHub CLI, then run:

   ```sh
   mise exec -- gh label create area:docs --color ededed --description "Documentation and repository guidance"
   mise exec -- gh label create area:tooling --color ededed --description "Development tooling and repository configuration"
   mise exec -- gh label create area:automation --color ededed --description "CI, workflows, and dependency automation"
   mise exec -- gh label create area:governance --color ededed --description "Contribution protocol, decisions, and repository governance"
   ```

   The same labels can be created in the repository settings UI.
   Labeling applies to same-repository PRs only; fork PRs are skipped
   because their token is read-only.

5. Review settings that GitHub templates do not copy: Actions
   permissions and policies, secrets, rulesets, wiki settings, and the
   Renovate app or runner.

6. Add language-specific tooling and verification. Governed development
   remains in bootstrap mode until the maintainer explicitly approves
   and records activation in `docs/repository-engineering.md`.

## Feedback

Consumer projects can report defects or propose improvements at
<https://github.com/njuyoung35/repo-base/issues/new/choose>. Include the
source repository, snapshot revision, affected component, and observed
behavior. Feedback is a proposal; adoption remains a maintainer decision.
Feedback on the bootstrap questions and patterns from actual use is
especially useful.

## Documentation

- [Repository Engineering](docs/repository-engineering.md)
- [Contributing](CONTRIBUTING.md)
- [Architecture Decisions](docs/adr/)
- [Changelog](CHANGELOG.md)
