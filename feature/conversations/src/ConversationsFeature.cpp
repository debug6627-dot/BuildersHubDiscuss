#include "buildersdiscuss/feature/conversations/ConversationsFeature.h"

namespace buildersdiscuss::feature::conversations {

QList<buildersdiscuss::core::models::ConversationSummary> ConversationsFeature::seedConversations() const
{
    return buildersdiscuss::core::models::sampleConversations();
}

} // namespace buildersdiscuss::feature::conversations

