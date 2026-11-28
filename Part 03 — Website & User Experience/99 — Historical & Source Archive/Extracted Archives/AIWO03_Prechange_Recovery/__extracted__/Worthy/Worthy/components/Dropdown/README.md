# Dropdown

`<Dropdown label value options set multi summary icon compact align>` — the one recipe for every choice: formats, quality, destinations, publishers, accounts.

- Button: 48px row on `--ds-sunken` with an inset `--ds-line-soft` (hover `--ds-line`); label left, value right, chevron turns when open. `compact` makes it a 34px pill on `--ds-fill`.
- Menu: solid `--ds-menu`, `--ds-r-card`, elevation 3 (`--ds-pop-shadow`); opens in `--ds-dur-in`, closes in `--ds-dur-out` with the exit ease.
- Items 40px: grey is for hover only; the chosen item shows a **tick on the right**. Rows may carry an icon or badge, a status dot (ok · idle · soon · warn) and an inline action (“Connect”).
- `multi` keeps the menu open. Escape and outside click close it.
