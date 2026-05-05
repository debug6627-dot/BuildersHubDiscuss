#include "buildersdiscuss/core/models/UserSummary.h"

namespace buildersdiscuss::core::models {

UserSummary sampleUser()
{
    return {
        QStringLiteral("seed-builder"),
        QStringLiteral("Builder"),
        QStringLiteral("builder"),
        QString(),
    };
}

} // namespace buildersdiscuss::core::models

