#pragma once

#include <QString>

namespace buildersdiscuss::core::network {

class AuthTokenProvider
{
public:
    virtual ~AuthTokenProvider();

    [[nodiscard]] virtual QString bearerToken() const = 0;
};

} // namespace buildersdiscuss::core::network

