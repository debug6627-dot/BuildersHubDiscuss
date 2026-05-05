#include "buildersdiscuss/core/models/ProjectSummary.h"

namespace buildersdiscuss::core::models {

QList<ProjectSummary> sampleProjects()
{
    return {
        {
            QStringLiteral("project-buildershub"),
            QStringLiteral("BuildersHub"),
            QStringLiteral("owner-metalhuman38"),
            QStringLiteral("metalhuman38"),
            {QStringLiteral("Kotlin"), QStringLiteral("Qt"), QStringLiteral("Collaboration")},
        },
        {
            QStringLiteral("project-neighbourhood-solar"),
            QStringLiteral("Neighbourhood Solar Retrofit"),
            QStringLiteral("seed-builder-riley"),
            QStringLiteral("Riley Builder"),
            {QStringLiteral("Energy"), QStringLiteral("Hardware"), QStringLiteral("Community")},
        },
    };
}

} // namespace buildersdiscuss::core::models

