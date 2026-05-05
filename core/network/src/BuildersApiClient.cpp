#include "buildersdiscuss/core/network/BuildersApiClient.h"

#include <utility>

namespace buildersdiscuss::core::network {

BuildersApiClient::BuildersApiClient(QUrl baseUrl)
    : m_baseUrl(std::move(baseUrl))
{
}

const QUrl &BuildersApiClient::baseUrl() const
{
    return m_baseUrl;
}

QNetworkAccessManager &BuildersApiClient::networkAccessManager()
{
    return m_networkAccessManager;
}

} // namespace buildersdiscuss::core::network
