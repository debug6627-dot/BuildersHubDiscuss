# BuildersDiscuss Qt Implementation Strategy

## Purpose

BuildersDiscuss should be the focused companion client for BuildersHub interactions: instant project discussion, direct messages, unread state, and lightweight account settings. BuildersHub remains the source for identity, profiles, projects, discovery, connections, and collaboration membership.

The important boundary is this:

- BuildersHub answers who the user is, what projects exist, who can access them, and what social/collaboration state is valid.
- BuildersDiscuss answers how users communicate once that access exists.
- The cloud backend stays the authority for auth, permissions, message writes, room membership, and realtime fanout.
- The Qt client should never talk directly to Firestore or duplicate server-side authorization logic.

## Current State Observed

The Qt project at `C:\Users\Metal\BuildersDiscuss` is a clean modular scaffold. It builds around these layers:

- `app/`: `main.cpp` and the QML shell.
- `core/models/`: sample value types for users, projects, conversations, and messages.
- `core/domain/`: repository interfaces for auth session, conversations, messages, and project context.
- `core/network/`: a base API client, auth token provider interface, and raw WebSocket wrapper.
- `core/storage/`: SQLite shell plus in-memory pending outbox and unread state stores.
- `core/ui/`: shared QML primitives such as palette, nav item, avatar, message bubble, and unread badge.
- `feature/auth/`: mock sign-in UI.
- `feature/conversations/`: mock conversation list.
- `feature/project-discussion/`: mock project timeline and composer.
- `feature/direct-message/`: placeholder direct message screen.
- `feature/settings/`: placeholder settings screen.

The structure is right for the goal, but most screens still use local QML sample arrays and temporary state. The next work should replace those stubs with real state holders, repositories, storage, and backend contracts without collapsing the layers into each other.

## BuildersHub Side Observed

BuildersHub already has the right server and domain direction for this:

- Server routes are under `/api`.
- Auth is resolved server-side from `Authorization: Bearer <firebase-id-token>`.
- App Check can be enforced on request paths where configured.
- Projects, connections, collaboration, auth user, and discovery already live as server features.
- Connection and collaboration are separate concepts:
  - Connection is builder-to-builder.
  - Collaboration is user-to-project.
- The Android app already uses a design-system approach: tokenized color, spacing, surfaces, buttons, avatars, social pills, and collaboration controls.

BuildersDiscuss should build on those boundaries instead of inventing a second product model.

## Product Boundary

BuildersHub mobile app:

- Account creation and profile ownership.
- Project creation and editing.
- Discovery and project browsing.
- Builder connection controls.
- Project collaboration controls.
- Inbox entry points for requests, invites, and notifications.

BuildersDiscuss Qt app:

- Session restore and sign in for existing BuildersHub users.
- Conversation list.
- Project discussion rooms.
- Direct messages.
- Message composer, delivery state, retry, and pending outbox.
- Unread state.
- Notification settings.
- Account sign out.

Do not make BuildersDiscuss a second BuildersHub. It should be a communication client backed by BuildersHub identity and project context.

## Recommended First Real Implementation Slice

The cleanest path is not to start with realtime. Start by making the app packageable, tokenized, and data-driven, then add realtime after REST and cache are stable.

### 1. Packaging Foundation

Create a reliable local and release packaging path before the app grows:

- Add `CMakePresets.json` for repeatable Debug and Release configuration.
- Add a Windows packaging script, for example `scripts/package-windows.ps1`.
- Use CMake install rules and `windeployqt` for Qt runtime deployment.
- Keep generated `build/` directories out of source.
- Confirm QML module plugins are deployed with the package.
- Keep app identity stable: product name, executable name, icon path, organization name, and application id.

Suggested output:

- `build/` remains local only.
- `dist/windows/BuildersDiscuss/` becomes a generated package folder.
- A clean zip or installer can be made from `dist/windows/BuildersDiscuss/`.

This matters because Qt apps can work in Qt Creator but fail when launched outside the build tree if QML modules, platform plugins, image formats, or WebSockets runtime pieces are missing.

### 2. Core UI And Design System

Port BuildersHub design-system intent into Qt as QML primitives, not copied screen layouts.

Add or expand `Core.Ui` around:

- `Theme.qml` or token singletons for colors, spacing, radius, opacity, and type sizes.
- `AppButton.qml`.
- `AppIconButton.qml`.
- `AppTextField.qml`.
- `AppSurface.qml`.
- `AppHeader.qml`.
- `ConversationRow.qml`.
- `ProjectRoomHeader.qml`.
- `MessageComposer.qml`.
- `DeliveryStateBadge.qml`.
- `PresenceDot.qml`, only when backed by real state.

BuildersHub Android is mobile-first. BuildersDiscuss should be desktop-first but still able to scale to mobile later. Keep the visual language related, but make the layout denser and more operational:

- Left rail or sidebar for conversations.
- Main timeline panel.
- Right context panel later for project details, collaborators, files, or pinned messages.
- No decorative card stacking.
- Clear unread and selected states.
- Keyboard-friendly composer and navigation.

### 3. Cloud Backend Contract

Add a server-side discussion feature before wiring the Qt app deeply.

Recommended server feature:

```text
server/features/discussion/
  http/
  domain/
  data/
  realtime/
```

Initial REST endpoints:

```text
GET  /api/discussions/bootstrap
GET  /api/conversations
POST /api/conversations/direct
GET  /api/conversations/{conversationId}/messages?before={cursor}&limit={limit}
POST /api/conversations/{conversationId}/messages
POST /api/conversations/{conversationId}/read
GET  /api/projects/{projectId}/rooms
POST /api/projects/{projectId}/rooms
```

Initial realtime endpoint:

```text
GET /api/discussions/realtime
```

The WebSocket should authenticate with the same user identity as REST. If the desktop client cannot use the same App Check posture as Android, that must be an explicit backend policy, not an accidental bypass.

Recommended realtime events:

```text
message.created
message.updated
message.deleted
conversation.read
conversation.updated
room.member.updated
typing.started
typing.stopped
```

Start with `message.created`, `conversation.updated`, and `conversation.read`. Typing indicators and presence can wait.

### 4. Replace QML Mocks With State Models

QML screens should not own business state. They should bind to view models and list models exposed from C++.

Add concrete classes such as:

```text
core/network/
  DiscussionApiClient
  DiscussionRealtimeClient
  NetworkError

core/storage/
  DiscussionDatabase
  ConversationDao
  MessageDao
  PendingMessageDao
  ReadStateDao

feature/conversations/
  ConversationListModel
  ConversationsController

feature/project-discussion/
  MessageListModel
  ProjectDiscussionController

feature/direct-message/
  DirectMessageController
```

Use `QAbstractListModel` for conversation and message lists. Keep repository calls inside controllers or state holders, not inside QML.

The pattern should be:

```text
QML screen -> controller/view model -> repository -> network/storage
```

Not:

```text
QML screen -> network client
```

### 5. SQLite Cache And Outbox

The desktop app needs to feel instant even when network state is imperfect.

Minimum tables:

```text
auth_session
conversations
conversation_members
messages
pending_messages
unread_state
project_context
sync_state
```

Initial behavior:

- Load cached conversations immediately.
- Refresh from REST after session restore.
- Store outgoing messages in `pending_messages`.
- Render pending messages in the timeline with delivery state.
- Retry pending messages with idempotency keys.
- Mark read state locally and sync to server.

This gives the app reliability before realtime becomes sophisticated.

## Backend Authorization Rules

Discussion access should derive from existing BuildersHub state:

- Direct messages require a valid builder-to-builder relationship or an explicit server policy allowing message requests.
- Project room access requires project collaboration membership or a project visibility policy that allows read-only viewing.
- Inviting someone to a project room should not bypass project collaboration authorization.
- Leaving a project discussion should not necessarily leave the project collaboration unless the product explicitly says so.
- Blocking a user should affect direct messages and possibly hide their messages according to server policy.

The server should return small UI-ready relationship state where needed, but the client must treat it as read-only state from the backend.

## Desktop Auth Strategy

The current Android app can rely on mobile auth assumptions that may not map directly to Qt desktop.

Pick one desktop strategy early:

- Existing Firebase ID token flow if the Qt client can obtain and refresh tokens safely.
- Browser-based sign-in that returns a short-lived authorization code to the desktop client.
- Device-code style sign-in for desktop.
- Development-only token paste, gated behind a non-production build flag.

Avoid a permanent custom desktop auth shortcut. It will leak into production decisions if it is not contained from the start.

## Suggested Module Evolution

Keep the current module tree, but make these additions as the app becomes real:

```text
core/config/
  environment, base URLs, feature flags

core/logging/
  structured logs and diagnostics

core/network/
  REST client, JSON codecs, auth header attachment, error mapping

core/storage/
  SQLite schema, migrations, DAOs, cache policies

core/state/
  app session, connectivity, sync coordinator

core/ui/
  design tokens and reusable controls
```

Feature modules should depend on `core/domain`, `core/models`, `core/ui`, and the specific application services they need. They should not depend on each other.

## Packaging Plan

Windows first:

- Add CMake install rules for the executable, QML modules, and runtime assets.
- Add `scripts/package-windows.ps1`.
- Run CMake build in Release mode.
- Run `cmake --install`.
- Run `windeployqt` against the installed executable.
- Smoke-test the installed executable outside Qt Creator.
- Zip or package the installed folder.

Later:

- macOS: use `macdeployqt` and sign/notarize when distribution is real.
- Linux: choose AppImage, Flatpak, or distro packages.
- Android/mobile Qt: only after desktop architecture is stable.

## Cloud Backend Plan

Start with BuildersHub server, not a separate service.

Reason:

- Existing auth and project/collaboration rules already live there.
- The discussion feature needs project and social graph authorization.
- A separate backend would duplicate identity and access checks too early.

Implementation shape:

```text
server/features/discussion/domain/
  DiscussionRoom
  DiscussionMessage
  Conversation
  ConversationMember
  MessageDeliveryState

server/features/discussion/data/
  DiscussionRepository
  FirestoreDiscussionRepository

server/features/discussion/http/
  DiscussionRoutes
  DiscussionDtos

server/features/discussion/realtime/
  DiscussionRealtimeSession
  DiscussionEventPublisher
```

Firestore can be the first backing store if that matches the existing server data layer. Do not couple the Qt client to Firestore collections. If message volume later justifies a different store, the server repository boundary is where that change belongs.

## Initial Implementation Order

1. Add packaging scripts and build presets for BuildersDiscuss.
2. Expand `Core.Ui` into a real design-system layer using BuildersHub token intent.
3. Replace QML sample arrays with `QAbstractListModel`-backed state.
4. Add server discussion contract docs and DTOs.
5. Implement REST bootstrap and conversation list.
6. Implement SQLite cache for conversations and messages.
7. Implement message send with pending outbox and retry.
8. Add WebSocket realtime for new messages and conversation updates.
9. Wire project discussion rooms to BuildersHub project/collaboration authorization.
10. Wire direct messages to connection authorization.
11. Add packaging smoke tests and release artifact generation.

## Guardrails

- Do not let QML call repositories or network clients directly.
- Do not let the Qt app talk directly to Firestore.
- Do not duplicate BuildersHub authorization in the client.
- Do not add fake presence, fake follower counts, or fake online state once real data begins.
- Do not make project collaboration writes from BuildersDiscuss unless the server contract explicitly supports it.
- Do not mix direct messages and project rooms into one ambiguous model. They can share message infrastructure, but their authorization and product meaning are different.
- Do not build the full realtime system before REST, cache, and outbox are working.
- Do not treat App Check differences as an implementation detail. Desktop auth and attestation need a named policy.

## Next Practical Pass

The next pass should be small but foundational:

1. Add `qt.md` as the implementation strategy.
2. Add package/build presets and a Windows package script.
3. Expand `Core.Ui` tokens and controls.
4. Introduce C++ list models for conversations and messages.
5. Move current QML mock data behind those models, still using sample data internally.

That gives the app a real architecture without forcing the backend to be finished first. After that, swapping sample repositories for REST, SQLite, and realtime becomes a controlled implementation step instead of a rewrite.
