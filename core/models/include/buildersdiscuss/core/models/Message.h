#pragma once

#include <QList>
#include <QString>

namespace buildersdiscuss::core::models {

enum class MessageDeliveryState
{
    Pending,
    Sent,
    Failed,
};

struct Message
{
    QString id;
    QString conversationId;
    QString senderUserId;
    QString senderDisplayName;
    QString body;
    qint64 createdAtEpochMillis = 0;
    bool outgoing = false;
    MessageDeliveryState deliveryState = MessageDeliveryState::Sent;
};

QList<Message> sampleMessages();

} // namespace buildersdiscuss::core::models
