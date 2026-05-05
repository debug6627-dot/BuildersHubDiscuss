#pragma once

#include "buildersdiscuss/core/models/ProjectSummary.h"

namespace buildersdiscuss::core::domain {

class ProjectContextRepository
{
public:
    virtual ~ProjectContextRepository();

    [[nodiscard]] virtual QList<buildersdiscuss::core::models::ProjectSummary> visibleProjects() const = 0;
};

} // namespace buildersdiscuss::core::domain

