#pragma once

#include "buildersdiscuss/core/models/ConversationSummary.h"

namespace buildersdiscuss::feature::conversations {

class ConversationsFeature
{
public:
    [[nodiscard]] QList<buildersdiscuss::core::models::ConversationSummary> seedConversations() const;
};

} // namespace buildersdiscuss::feature::conversations

