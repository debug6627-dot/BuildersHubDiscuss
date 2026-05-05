#pragma once

#include <QList>
#include <QString>

namespace buildersdiscuss::core::models {

enum class ConversationKind
{
    ProjectRoom,
    DirectMessage,
};

struct ConversationSummary
{
    QString id;
    ConversationKind kind = ConversationKind::ProjectRoom;
    QString title;
    QString subtitle;
    QString lastMessagePreview;
    int unreadCount = 0;
    qint64 updatedAtEpochMillis = 0;
};

QList<ConversationSummary> sampleConversations();

} // namespace buildersdiscuss::core::models
