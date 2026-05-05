#include "buildersdiscuss/feature/projectdiscussion/ProjectDiscussionFeature.h"

namespace buildersdiscuss::feature::projectdiscussion {

QList<buildersdiscuss::core::models::Message> ProjectDiscussionFeature::seedMessages() const
{
    return buildersdiscuss::core::models::sampleMessages();
}

} // namespace buildersdiscuss::feature::projectdiscussion

