# Resolving review threads on GitHub

You stored REST comment ids during collection. GitHub only resolves a thread by its
GraphQL node id, so there are two steps: find which thread holds each comment, then
resolve that thread.

## Find the thread

Pass the owner, repo and PR number as typed `-f`/`-F` arguments so the shell never has
to quote them inside the query:

```sh
gh api graphql -F pr=42 -f owner=acme -f name=todo-app -f query='
query($owner: String!, $name: String!, $pr: Int!, $after: String) {
  repository(owner: $owner, name: $name) {
    pullRequest(number: $pr) {
      reviewThreads(first: 100, after: $after) {
        nodes {
          isResolved
          id
          comments(first: 50) { nodes { databaseId } pageInfo { hasNextPage } }
        }
        pageInfo { endCursor hasNextPage }
      }
    }
  }
}'
```

A comment id can sit anywhere in a thread, including in a reply, so look through every
comment of every thread, not just the first.

When the id isn't there:

- If the thread list says `hasNextPage`, run the query again with `-f after=<endCursor>`.
- If a single thread has more than 50 comments, query that thread's comments separately
  before giving up.

Resolve a thread only when a comment's `databaseId` equals your stored id exactly. Close
enough is not enough.

## Resolve it

```sh
gh api graphql -f thread=<thread node id> -f query='
mutation($thread: ID!) {
  resolveReviewThread(input: { threadId: $thread }) { thread { isResolved } }
}'
```

The reply should say `isResolved: true`. Anything else, report the thread as still open
rather than retrying blindly.
