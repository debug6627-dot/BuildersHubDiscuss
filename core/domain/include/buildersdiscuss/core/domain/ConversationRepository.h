#pragma once

#include "buildersdiscuss/core/models/ConversationSummary.h"

namespace buildersdiscuss::core::domain {

class ConversationRepository
{
public:
    virtual ~ConversationRepository();

    [[nodiscard]] virtual QList<buildersdiscuss::core::models::ConversationSummary> conversations() const = 0;
};

} // namespace buildersdiscuss::core::domain

