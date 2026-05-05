#pragma once

#include "buildersdiscuss/core/models/Message.h"

namespace buildersdiscuss::feature::projectdiscussion {

class ProjectDiscussionFeature
{
public:
    [[nodiscard]] QList<buildersdiscuss::core::models::Message> seedMessages() const;
};

} // namespace buildersdiscuss::feature::projectdiscussion

