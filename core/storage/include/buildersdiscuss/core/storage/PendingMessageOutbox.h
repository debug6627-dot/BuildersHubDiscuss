#pragma once

#include "buildersdiscuss/core/models/Message.h"

namespace buildersdiscuss::core::storage {

class PendingMessageOutbox
{
public:
    void enqueue(buildersdiscuss::core::models::Message message);
    [[nodiscard]] QList<buildersdiscuss::core::models::Message> pendingMessages() const;

private:
    QList<buildersdiscuss::core::models::Message> m_pendingMessages;
};

} // namespace buildersdiscuss::core::storage

