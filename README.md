# BuildersDiscuss

BuildersDiscuss is the dedicated Qt client for BuildersHub interactions.

The BuildersHub app remains focused on identity, projects, discovery,
connections, collaboration requests, and profile/project state. This app owns
the realtime interaction surface:

- project discussion rooms
- direct messages
- unread state
- message history
- pending message outbox
- focused desktop-first interaction UI

## Structure

- `app`: thin Qt Quick executable shell and top-level routing.
- `core/models`: shared C++ value types.
- `core/domain`: repository contracts and use-case boundaries.
- `core/network`: REST/WebSocket client boundaries and token attachment.
- `core/storage`: SQLite cache, pending outbox, and unread state boundaries.
- `core/ui`: shared QML primitives.
- `feature/auth`: sign in and session restore.
- `feature/conversations`: conversation list and unread state.
- `feature/project-discussion`: project rooms, message timeline, composer.
- `feature/direct-message`: one-to-one messages.
- `feature/settings`: account, sign out, notification settings.

## Build

Use Qt Creator with a Qt Quick Application style kit, or build manually:

```sh
cmake -S . -B build -DCMAKE_PREFIX_PATH=/path/to/Qt/6.x
cmake --build build --parallel
```

The app target is `buildersdiscuss`.

