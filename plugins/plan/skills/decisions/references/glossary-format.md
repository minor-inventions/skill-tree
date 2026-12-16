# Glossary format

The glossary lives at the path in the house file. It's a list of definitions and nothing
else: no requirements, todos, design notes or implementation detail.

## Shape

```markdown
# Glossary

One or two sentences on what the product is, so the terms have a frame.

## Lists

**List**:
A named, ordered collection of todos owned by one user.
_Avoid_: project, board

**Archived list**:
A list hidden from the sidebar but kept, with its todos, until deleted.
_Avoid_: closed list, old list

## Sharing

**Collaborator**:
A user who can edit a list they don't own.
_Avoid_: member, guest
```

## Rules

- **Pick one name.** When several words mean the same concept, choose the best one and
  list the rest under `_Avoid_`.
- **Say what it is, not what it does.** One or two sentences.
- **Only this product's terms.** Timeouts, retries, error types and other general
  programming ideas don't belong, however often the code uses them.
- **Group under headings** once clusters appear. A flat list is fine while it's short.
- **Settle conflicts before writing.** If a new definition clashes with an existing one,
  resolve it with the decider first, then update both the glossary and any code or docs
  using the losing word, or file a follow-up for that cleanup.

## Large codebases

If the repo has clearly separate areas with their own language (say, ordering and
billing), the house file may list one glossary per area instead of one file. Then put a
term in the glossary of the area that owns it, and ask only when more than one could.
Note relationships between areas ("ordering emits OrderPlaced; billing consumes it") in
whichever index file the house file names, or at the top of each glossary.

Create glossary files lazily: only when there's a settled term to write.
