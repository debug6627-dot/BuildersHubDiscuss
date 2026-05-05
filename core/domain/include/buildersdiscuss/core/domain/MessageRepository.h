#pragma once

#include "buildersdiscuss/core/models/Message.h"

namespace buildersdiscuss::core::domain {

class MessageRepository
{
public:
    virtual ~MessageRepository();

    [[nodiscard]] virtual QList<buildersdiscuss::core::models::Message> messages(const QString &conversationId) const = 0;
    virtual void enqueueMessage(const QString &conversationId, const QString &body) = 0;
};

} // namespace buildersdiscuss::core::domain

