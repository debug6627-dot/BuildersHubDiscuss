#pragma once

#include <QObject>
#include <QUrl>
#include <QWebSocket>

namespace buildersdiscuss::core::network {

class RealtimeClient : public QObject
{
    Q_OBJECT

public:
    explicit RealtimeClient(QObject *parent = nullptr);

    void connectTo(const QUrl &url);
    void disconnectFromServer();

signals:
    void connected();
    void disconnected();
    void textMessageReceived(const QString &message);

private:
    QWebSocket m_socket;
};

} // namespace buildersdiscuss::core::network

