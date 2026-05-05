#include "buildersdiscuss/core/network/RealtimeClient.h"

namespace buildersdiscuss::core::network {

RealtimeClient::RealtimeClient(QObject *parent)
    : QObject(parent)
{
    QObject::connect(&m_socket, &QWebSocket::connected, this, &RealtimeClient::connected);
    QObject::connect(&m_socket, &QWebSocket::disconnected, this, &RealtimeClient::disconnected);
    QObject::connect(&m_socket, &QWebSocket::textMessageReceived, this, &RealtimeClient::textMessageReceived);
}

void RealtimeClient::connectTo(const QUrl &url)
{
    m_socket.open(url);
}

void RealtimeClient::disconnectFromServer()
{
    m_socket.close();
}

} // namespace buildersdiscuss::core::network

