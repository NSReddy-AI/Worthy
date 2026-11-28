# NextBar

`<NextBar back backLabel next label busy disabled saved extra>` — the next-action bar, fixed bottom-right on every stage.

- A 60px floating glass pill (`--ds-bar-bg`, `--ds-bar-edge`, `--ds-bar-shadow`): back (44px round), the save state, then the **one** primary step.
- Save state is a dot plus words: “Saved” (ok) or “Saving…” (warn).
- Busy shows “Working…” and disables the button. Used with `<StageFrame main side bar>`, which lays out main panel left and side panel right.
