# Agentic Theme Builder Reference

## Concept

The theme builder lets merchants describe storefront changes in natural language while the system stores schema-validated JSON theme documents. The agent proposes deterministic section changes, validates them, previews them, and publishes only approved versions.

## Theme Document Rules

- Use JSON schema or Zod schema validation.
- Include schema version, store ID, sections, blocks, content fields, style tokens, and navigation references.
- Version every saved change.
- Keep draft, preview, and published states separate.
- Published versions should be immutable.

## Safety Rules

- Do not execute arbitrary merchant JavaScript.
- Do not allow unsafe HTML injection.
- Sanitize all merchant-provided rich text.
- Restrict images and files to validated uploads.
- Enforce size, type, and dimension limits.
- Render from known deterministic section components only.

## Section Examples

- hero.
- featured products.
- collection grid.
- product detail.
- testimonials.
- FAQ.
- email capture.
- announcement bar.
- footer.

## Agent Workflow

1. Parse merchant intent.
2. Generate a proposed JSON patch.
3. Validate the patch against schema.
4. Sanitize content.
5. Create a preview version.
6. Show diff and preview.
7. Publish only after explicit approval.

## Acceptance Criteria

- invalid theme documents cannot be saved.
- unsafe HTML is sanitized or rejected.
- no merchant JavaScript runs in storefront render paths.
- preview and published versions are distinct.
- storefront sections render deterministically from schema-approved data.
