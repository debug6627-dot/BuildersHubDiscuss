#pragma once

#include <QSqlDatabase>
#include <QString>

namespace buildersdiscuss::core::storage {

class DiscussDatabase
{
public:
    explicit DiscussDatabase(QString connectionName = QStringLiteral("buildersdiscuss"));

    [[nodiscard]] QSqlDatabase database() const;
    [[nodiscard]] bool open(const QString &path);

private:
    QString m_connectionName;
};

} // namespace buildersdiscuss::core::storage

