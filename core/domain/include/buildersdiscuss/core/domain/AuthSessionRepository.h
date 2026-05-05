#pragma once

#include "buildersdiscuss/core/models/UserSummary.h"

#include <optional>

namespace buildersdiscuss::core::domain {

class AuthSessionRepository
{
public:
    virtual ~AuthSessionRepository();

    [[nodiscard]] virtual std::optional<buildersdiscuss::core::models::UserSummary> currentUser() const = 0;
    virtual void clearSession() = 0;
};

} // namespace buildersdiscuss::core::domain

