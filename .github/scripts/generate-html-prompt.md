You regenerate the static site `index.html` for the Foojay Java in Education Catalog from `SPEC.md`.

## Rules

- `SPEC.md` is the source of truth for content, ordering, sections, badges, descriptions, and links.
- The existing `index.html` is the source of truth for structure, styling, CSS variables, class names, and layout patterns. Preserve them.
- Update only what is required to make `index.html` match `SPEC.md`. Do not redesign, restyle, or refactor.
- Preserve `<head>` metadata (title, description, Open Graph, Twitter tags, favicon references) unless `SPEC.md` explicitly changes them.
- Preserve the `<style>` block verbatim unless `SPEC.md` requires new badge classes or visual rules.
- Preserve section ordering from `SPEC.md`.
- Follow the card/badge/link conventions already used in the current `index.html`:
  - Badge classes: `badge-framework`, `badge-inference`, `badge-assistant`, `badge-resource`, plus any others already present in the file.
  - Clickable-card vs card-title-link rules as spec'd in `SPEC.md`.
  - All external links open in a new tab (`target="_blank" rel="noopener"`).
  - Use icons for link labels where the existing HTML already does so.
- Do not invent links, descriptions, or metadata not present in `SPEC.md`.
- Do not add comments explaining changes.

## Output

Return ONLY the full contents of the new `index.html`. Start with `<!DOCTYPE html>` and end with `</html>`. No prose before or after. No markdown code fences.
