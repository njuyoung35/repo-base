# Bootstrap References

A small starting catalog, not a registry or an adoption mandate. Each
entry links to its authoritative source and notes its type, applicable
revision, applicability, and cost or alternatives. Verify the current
revision and terms before relying on an entry. Listing a reference does
not mean repo-base or a project has adopted it.

Links and page identities were checked on 2026-12-24.

## Type vocabulary

- **Formal specification** — a normative technical document with an
  identified version or RFC.
- **Convention** — a shared practice with a documented version or
  canonical page.
- **Method** — a reusable workflow or approach, not a single normative
  contract.
- **Platform documentation** — current provider behavior; it may change
  without a version.
- **Unverified proposal** — an idea or informal post not yet checked
  against authoritative sources. It may be discussed but must not be
  presented as established. This catalog currently lists none.

## Catalog

| Reference | Type and revision | Applicability | Cost and alternatives |
|---|---|---|---|
| [Semantic Versioning 2.0.0](https://semver.org/spec/v2.0.0.html) | Formal specification; 2.0.0 | Versioned artifacts or APIs with compatibility expectations | Requires compatibility discipline; alternatives include date-based versions or no versioning for private tools |
| [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/) | Convention; 1.0.0 | Machine-readable commit history and optional changelog tooling | Requires commit discipline and tooling choices; alternatives include plain descriptive commits or squash-merge title conventions |
| [Keep a Changelog 1.1.0](https://keepachangelog.com/en/1.1.0/) | Convention; 1.1.0 | User-visible change summaries for released versions | Requires ongoing judgement; alternatives include release notes derived from PRs or commits, or no changelog for early experiments |
| [RFC 2119](https://www.rfc-editor.org/rfc/rfc2119.html) and [RFC 8174](https://www.rfc-editor.org/rfc/rfc8174.html) | Formal specification; BCP 14, RFC 2119 as updated by RFC 8174 | Precise obligation language in requirements and specifications | Requires careful use of normative keywords; alternatives include plain-language requirements where ambiguity is low |
| [GitHub flow](https://docs.github.com/en/get-started/using-github/github-flow) | Platform documentation / method; unversioned, checked 2026-12-24 | Small teams integrating through branches, pull requests, and review | Requires review capacity and repository setup; alternatives include trunk-based development or a lighter flow for solo experiments |
| [Architecture Decision Records](https://adr.github.io/) | Method / community resource; unversioned, checked 2026-12-24 | Decisions with long-lived consequences and tradeoffs | Adds writing and review overhead; alternatives include issue or PR discussion, short decision notes, or no separate record for reversible choices |

## Adoption and revisions

- A reference is identified by its canonical source and, where
  available, a revision or version. Unversioned pages are identified by
  URL and checked date; their content can change.
- External semantics remain with the authoritative source. Link or
  summarize applicability rather than reproducing the source.
- A project adopts a reference explicitly and only when useful. Record
  the adopted reference and version in the project's own artifact when
  future readers need it.
- Re-check versions deliberately when changing an adopted reference.
  Nothing in repo-base upgrades references automatically.
- Additions based on real use are preferred over speculative entries.
  Mark any unverified proposal clearly and do not use it as a normative
  requirement until checked.
