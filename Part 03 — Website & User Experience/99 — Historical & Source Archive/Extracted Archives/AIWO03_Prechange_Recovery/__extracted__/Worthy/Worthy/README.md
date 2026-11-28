# Worthy

The interface system of Worthy Creative Studio. This page is taken from the latest app code in `NSReddy-AI/WORTHY_CREATIVE_STUDIO`, branch `feature/m0-helper-prototype` (commit 5244446, 23 Nov 2026), folder `app/src/design-system/`. `main` has only an empty `design-system/` placeholder. Everything here mirrors `tokens.css`, `base.css` and `components/`. Change it there, not here.

**Interface only.** Posters, videos and exports are drawn from each project's own data and never read these tokens, so changing the app's look never changes anyone's artwork.

## Content fundamentals

- Plain words, sentence case: "Continue", "Saved", "Saving…", "Working…", "Add audience", "Connect".
- Show state in words, not just colour: a dot plus "Saved"; ✓ / ○ / ! in checklists; "soon" on controls that aren't built yet.
- An empty value invites an action ("Add …") rather than looking broken.
- Shared labels live in `wording.ts` so every screen says the same thing.

## Visual foundations

### Colour: premium black and white

The approved look is **neutral, not navy**. Light mode is near-white panels on `#F5F5F5`, and the selected and primary look is **glossy black**. Dark mode is **deep black, never grey**: a true-black page (`#050505`), panels lifted only slightly, hairline edges, and a **white** primary button (owner, 19 Nov).

| Role | Light | Dark |
|---|---|---|
| `ds-page` | #F5F5F5 | #050505 |
| `ds-panel` | #FFFFFF | #0E0E0F |
| `ds-text` / `text-2` / `text-3` | #111 / #4D4D4D / #666 | #F5F5F5 / #BDBDC2 / #94949A |
| Selected (`ds-sel-bg`) | gradient #3A3A3A → #111 → #000 | gradient #2C2C2F → #1D1D20 |
| Primary (`ds-cta-bg`) | same glossy black, white ink | gradient #FFF → #ECECEC, black ink |
| Status ink | ok #1F8A4C · warn #B26A00 · err #B42318 | ok #3CCB7F · warn #F0A43A · err #F97066 |

Rules:
- Components read `--ds-*` tokens only. `npm run check:design` fails on any hard-coded colour or font in shared components and stages.
- There is one selected style, used for the dock, stage pill, tabs, switches, primary buttons and chosen chips.
- Grey is for hover only. A chosen menu item shows a tick on the right.
- Older names (`--navy`, `--ocean`, `--teal`…) still exist only as a **bridge** that points at neutral values. They are no longer brand colours.

### Type: Hanken Grotesk

One family for everything (`--ds-font-base`), with Noto Sans Telugu as the Telugu fallback (`:lang(te)`). The scale is caption/floor 13 · label 14 · body 15 · em 16 · section 20 · title 28, plus a fluid hero `clamp(2.6rem, 4.6vw, 4.1rem)`. Weights are 300 / 400 / 500 / 600. The app root is **107.5%**, so every rem size renders about 7.5% larger than those nominal numbers.

### Space, sizes, corners

- Space is on a 4px base (`ds-s1`…`ds-s8`). Controls are 30 / 36 / 44. Floating bars are 52, the side panel 380 and docked panels 360.
- Corners: xs 8 · sm 10 · ctl 12 · md 16 · card 18 · panel 22 · bar 26 · lg 28 · pill.

### Glass and elevation

- Floating bars use `--ds-bar-bg` with `blur(24px) saturate(1.6)`. Settings › Appearance › **Glass finish** (`html[data-finish]`) is subtle by default, with rich and off options.
- There are three elevation levels: 1 for bars and chips (`ds-bar-shadow`), 2 for panels and cards (`ds-panel-shadow`), 3 for menus and dialogs (`ds-pop-shadow`).

### Motion: calm and a little slow, never popping

The ease is `cubic-bezier(.22,1,.36,1)`, with `cubic-bezier(.4,0,1,1)` for exits. Durations: hover 180ms, in 320ms, out 220ms, panel 380ms, glide 460ms, tooltip delay 320ms. Elements shift 8px and scale in from .97. Reduced motion sets every duration to 0.

## Iconography

Lucide only (`lucide-react` ^0.577), at 18 / 20 / 24 px with a stroke of 1.6 (1.35 for fine icons). Icon-only buttons always carry a label, which is used as the tooltip.

## Components

The shared components are **Button, IconButton, Seg, Panel, Dropdown, Toggle, Row, Checklist and Fact**, plus the frame pieces **StageFrame** and **NextBar**. The live in-app page is at account menu → Design system (`#/design-system`).

## Open points

- **Contrast:** in light mode, `ds-ok-ink` (4.0:1) and `ds-warn-ink` (3.9:1) on `ds-page` fall just under AA for small text. The 11px "soon" tag and 10px badge initials break the 13px floor.
- **Not merged:** this system lives on a feature branch, not on `main`.
- **Legacy CSS:** `legacy/` still holds older stylesheets (`brand.css`, `atelier.css`…) that are being retired screen by screen.
