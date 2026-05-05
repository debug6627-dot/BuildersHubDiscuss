#pragma once

#include <QString>
#include <QStringList>

namespace buildersdiscuss::core::models {

struct ProjectSummary
{
    QString id;
    QString name;
    QString ownerUserId;
    QString ownerDisplayName;
    QStringList tags;
};

QList<ProjectSummary> sampleProjects();

} // namespace buildersdiscuss::core::models

