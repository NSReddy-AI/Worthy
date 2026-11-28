# Button

`<Button tone size icon iconAfter busy soon>` — primary (glossy black in light, white in dark), quiet (soft fill) or ghost (text only).

- Sizes: `sm` 30px (`--ds-ctl-sm`, caption text), `md` 36px (`--ds-ctl`, label text), `lg` 44px (`--ds-ctl-lg`, body text). Pill corners.
- **Primary** uses `--ds-cta-bg/ink/edge`, lifts 1px on hover and plays a light sweep (off when glass finish is off or motion is reduced). Keep one per screen: the next step.
- **Quiet** is `--ds-fill` with an inset `--ds-line-soft`; **ghost** is `--ds-text-2` with a `--ds-hover` wash.
- `soon` sets `aria-disabled` and adds the “soon” tag — the control keeps its place but does not act. `busy` sets `aria-busy`.
- Destructive: `.btn.is-danger` reads red (`--ds-err-ink`) and fills red once armed.
