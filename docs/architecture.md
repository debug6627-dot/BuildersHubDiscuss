# BuildersDiscuss Architecture

BuildersDiscuss is a companion client, not a replacement for BuildersHub.

## Product Boundary

BuildersHub owns:

- account setup
- profiles
- project creation
- project discovery
- builder connections
- project collaboration state

BuildersDiscuss owns:

- conversations
- direct messages
- project discussion rooms
- unread counts
- message history
- pending message outbox

## Dependency Rules

- `app` may depend on every module so it can compose the product.
- `feature/*` may depend on `core/*`.
- `feature/*` must not depend on other features directly.
- `core/*` must not depend on features or the app.
- server authorization remains the source of truth.

## Runtime Shape

```text
Qt Quick shell
  -> feature state objects
  -> domain repositories
  -> network/storage implementations
  -> BuildersHub server APIs
```

The Qt client should not write directly to Firestore for discussion state. Keep
the server responsible for access control, moderation hooks, rate limiting, and
project/collaboration authorization.

