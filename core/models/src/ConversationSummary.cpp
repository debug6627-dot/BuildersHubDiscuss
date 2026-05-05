#include "buildersdiscuss/core/models/ConversationSummary.h"

namespace buildersdiscuss::core::models {

QList<ConversationSummary> sampleConversations()
{
    return {
        {
            QStringLiteral("room-buildershub-general"),
            ConversationKind::ProjectRoom,
            QStringLiteral("BuildersHub / General"),
            QStringLiteral("Project room"),
            QStringLiteral("The project discussion shell is ready."),
            3,
            0,
        },
        {
            QStringLiteral("dm-riley"),
            ConversationKind::DirectMessage,
            QStringLiteral("Riley Builder"),
            QStringLiteral("Direct message"),
            QStringLiteral("Can you review the room access flow?"),
            1,
            0,
        },
    };
}

} // namespace buildersdiscuss::core::models

