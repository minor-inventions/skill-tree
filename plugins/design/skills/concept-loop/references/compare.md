# Comparison guide

## Building the matrix

Put the phase 1 jobs down the left side, starting with the one the "who, when, needs"
sentence names, and follow them with the standard rows listed below. Give each model a
column. In every cell, write a grade and a short reason; without the reason the owner
can't tell where they disagree with you.

Grades:

- **Strong**: the model handles it and the user never has to work around anything.
- **Partial**: it gets done, at a price the user pays: one more step, something tucked
  away, or a convention they must learn.
- **Weak**: it doesn't get done, or the price is so high it might as well not.

"Strong" is always from the user's side, including on cost rows. Don't add up grades.
Scan each column downward; a Weak on the top job sinks a model regardless of the rest.

### Standard rows

- **First use**: could a newcomer complete the flow unaided?
- **Speed**: is there any added wait or step, or anything that makes it feel sluggish?
- **Visible state**: is it always clear what the last action did, what's stored and what's
  still in progress?
- **Platform fit**: would it sit comfortably beside the platform's built-in apps, without
  conventions borrowed from elsewhere?
- **Motion**: do any high-frequency actions animate?
- **Build cost**: Strong if it's assembled from components the repo has; Partial if it
  needs a new view or component; Weak if it needs a new primitive, a new kind of network
  call, or a platform capability the app hasn't used before.

If a house-file product belief is at risk from any model, give it a row of its own.

```markdown
|  | <Model A> | <Model B> | <Model C> | <Model D> |
|---|---|---|---|---|
| **<top job>** | Strong: ... | Partial: ... | | |
| <next job> | | | | |
| First use | | | | |
| Speed | | | | |
| Visible state | | | | |
| Platform fit | | | | |
| Motion | | | | |
| Build cost | | | | |

**Recommendation:** <a single model, or a combination: <piece> from A, <piece> from C>
**Strongest rows:** <...>
**Weakest job:** <which, and the price the user pays>
**What would flip this:** <a fact or number>
```

Grading is done by a subagent that drew none of the frames. Give it the board screenshots
and the job list and nothing more.

## Decision record

Draft it in the working folder during the loop and copy it into the spec issue at the end.
If the decision creates a rule later work must follow, also add it to the decision records
folder named in the house file.

```markdown
## <What was decided> (<yyyy-mm-dd>, chosen by <who>)
**Decision:** <a sentence specific enough to build from>
**Reasons:** <matrix rows by name>
**Rejected:**
- <Model>: <row it lost>
- <Model>: <...>
**Reopen if:** <an observable trigger: a metric, a platform update, a count of complaints>
**Rule for later work:** <link to the record, or "none; this record covers it">

### Open questions
- <question> -> answered in <the spec | a later drill>
```

Every model goes under **Rejected**. Any model missing from that list tends to come back
as a fresh proposal a few weeks later.
