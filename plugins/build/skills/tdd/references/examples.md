# Test examples

Short examples of the rules in `SKILL.md`, in TypeScript and Python. The domain is a todo
app.

## Behavior through the public surface

TypeScript:

```ts
test("overdue items sort before items due today", () => {
  const list = sortForToday(
    [
      { title: "Pay rent", due: "2026-03-02" },
      { title: "Call vet", due: "2026-02-27" },
    ],
    { today: "2026-03-02" },
  );

  expect(list.map((t) => t.title)).toEqual(["Call vet", "Pay rent"]);
});
```

Python:

```python
def test_overdue_items_sort_before_items_due_today():
    items = [Todo("Pay rent", due="2026-03-02"), Todo("Call vet", due="2026-02-27")]

    result = sort_for_today(items, today="2026-03-02")

    assert [t.title for t in result] == ["Call vet", "Pay rent"]
```

The expected order is written out by hand. The test doesn't care how sorting works.

## Table of cases

```ts
test.each([
  ["buy milk", "Buy milk"],
  ["  trim me  ", "Trim me"],
  ["", null],
])("normalizeTitle(%j) -> %j", (input, expected) => {
  expect(normalizeTitle(input)).toBe(expected);
});
```

```python
@pytest.mark.parametrize("raw, expected", [
    ("buy milk", "Buy milk"),
    ("  trim me  ", "Trim me"),
    ("", None),
])
def test_normalize_title(raw, expected):
    assert normalize_title(raw) == expected
```

## Faking an edge you don't own

Pass the dependency in, so the test can hand over a fake without patching globals.

```ts
// Easy to test: the clock and the mailer are parameters.
function sendReminders(todos: Todo[], deps: { now: () => Date; mailer: Mailer }) { ... }

test("sends one reminder per item due within the hour", async () => {
  const sent: string[] = [];
  await sendReminders(fixtureTodos, {
    now: () => new Date("2026-03-02T09:00:00Z"),
    mailer: { send: async (msg) => { sent.push(msg.subject); } },
  });
  expect(sent).toEqual(["Reminder: Call vet"]);
});
```

The assertion is on what was sent, not on how many times `send` was called.

Prefer one method per external operation (`getUser`, `listTodos`) over a single generic
`request(path, options)`. Each fake then returns one shape and needs no branching.

## Hollow tests to avoid

```ts
// Recomputes the answer: passes whatever the code does.
expect(total(items)).toBe(items.reduce((s, i) => s + i.price, 0));

// Only checks a fake was called; the outcome could be wrong.
expect(mailer.send).toHaveBeenCalled();

// Tests the framework.
render(<Title text="Hello" />);
expect(screen.getByText("Hello")).toBeInTheDocument();
```

## UI tests

Assert what a person would notice: what's visible, which buttons are enabled, what was
submitted at the network edge, where navigation went. Accessible roles and labels make good
handles. Don't repeat a slow UI path just to check one more field; move that check to a
cheaper seam.
