# The risk call

One line, one of two labels, and the reason.

## Easy to undo

A plain revert restores the old behavior for every user, with nothing left over. Typical cases:

- UI changes, copy, layout.
- New code paths behind a flag or a setting that's off by default.
- Logic changes that don't write anything new to storage.
- Refactors with no behavior change.

Example: **Easy to undo**: it only changes how the list is sorted; reverting restores the
old order.

## Hard to undo

Reverting the code isn't enough, because something outside the code changed. Typical
cases:

- Migrates, rewrites or deletes stored data.
- Changes a file, database or API format that other versions or other services read.
- Sends something out: emails, notifications, webhooks, published packages, public pages.
- Charges, refunds or otherwise moves money.
- Changes permissions, auth, identifiers, or anything users or the OS have already
  granted.
- Changes a public contract other teams or customers build on.

Example: **Hard to undo**: it moves saved filters into a new table; reverting the code
leaves them in the new table and the old version won't find them.

For hard-to-undo changes, add how you'd recover if it goes wrong (a backup, a reverse
migration, a kill switch), or say there isn't one.

## Most likely failure

Say it in user terms and name the most likely failure, not every possible one: "If the
date parsing is wrong, some tasks could show as overdue a day early." Not "possible
regression in date utils".
