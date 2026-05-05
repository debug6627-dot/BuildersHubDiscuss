#include "buildersdiscuss/core/storage/UnreadStateStore.h"

namespace buildersdiscuss::core::storage {

void UnreadStateStore::setUnreadCount(const QString &conversationId, int unreadCount)
{
    m_unreadByConversationId.insert(conversationId, unreadCount);
}

int UnreadStateStore::unreadCount(const QString &conversationId) const
{
    return m_unreadByConversationId.value(conversationId, 0);
}

} // namespace buildersdiscuss::core::storage

