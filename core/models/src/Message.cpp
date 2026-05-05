#include "buildersdiscuss/core/models/Message.h"

namespace buildersdiscuss::core::models {

QList<Message> sampleMessages()
{
    return {
        {
            QStringLiteral("msg-1"),
            QStringLiteral("room-buildershub-general"),
            QStringLiteral("seed-builder-riley"),
            QStringLiteral("Riley Builder"),
            QStringLiteral("I created the first project room and linked it to BuildersHub collaboration state."),
            0,
            false,
            MessageDeliveryState::Sent,
        },
        {
            QStringLiteral("msg-2"),
            QStringLiteral("room-buildershub-general"),
            QStringLiteral("me"),
            QStringLiteral("You"),
            QStringLiteral("Good. Keep discussion membership server-authorized."),
            0,
            true,
            MessageDeliveryState::Sent,
        },
    };
}

} // namespace buildersdiscuss::core::models

