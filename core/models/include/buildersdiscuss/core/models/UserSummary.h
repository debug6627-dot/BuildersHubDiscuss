#pragma once

#include <QString>

namespace buildersdiscuss::core::models {

struct UserSummary
{
    QString id;
    QString displayName;
    QString username;
    QString avatarUrl;
};

UserSummary sampleUser();

} // namespace buildersdiscuss::core::models

