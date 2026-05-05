#pragma once

#include <QNetworkAccessManager>
#include <QUrl>

namespace buildersdiscuss::core::network {

class BuildersApiClient
{
public:
    explicit BuildersApiClient(QUrl baseUrl = {});

    [[nodiscard]] const QUrl &baseUrl() const;
    [[nodiscard]] QNetworkAccessManager &networkAccessManager();

private:
    QUrl m_baseUrl;
    QNetworkAccessManager m_networkAccessManager;
};

} // namespace buildersdiscuss::core::network

