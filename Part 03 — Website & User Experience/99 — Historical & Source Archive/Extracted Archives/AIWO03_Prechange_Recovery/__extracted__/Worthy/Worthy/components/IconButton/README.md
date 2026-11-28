# IconButton

`<IconButton icon label on>` — 36px round icon-only button.

- `label` becomes both `aria-label` and the tooltip; it is required.
- Rest: transparent with `--ds-icon`; hover `--ds-hover`; `on` uses the selected look (`--ds-sel-bg/ink/edge`) and sets `aria-pressed`.
- Icons are Lucide, 20px (`--ds-icon-md`) at stroke 1.6 (`--ds-icon-stroke`).
