#pragma once

#include <QHash>
#include <QString>

namespace buildersdiscuss::core::storage {

class UnreadStateStore
{
public:
    void setUnreadCount(const QString &conversationId, int unreadCount);
    [[nodiscard]] int unreadCount(const QString &conversationId) const;

private:
    QHash<QString, int> m_unreadByConversationId;
};

} // namespace buildersdiscuss::core::storage

