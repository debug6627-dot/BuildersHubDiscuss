#include "buildersdiscuss/core/storage/PendingMessageOutbox.h"

#include <utility>

namespace buildersdiscuss::core::storage {

void PendingMessageOutbox::enqueue(buildersdiscuss::core::models::Message message)
{
    m_pendingMessages.append(std::move(message));
}

QList<buildersdiscuss::core::models::Message> PendingMessageOutbox::pendingMessages() const
{
    return m_pendingMessages;
}

} // namespace buildersdiscuss::core::storage
