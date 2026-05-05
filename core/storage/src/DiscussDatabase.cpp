#include "buildersdiscuss/core/storage/DiscussDatabase.h"

#include <utility>

namespace buildersdiscuss::core::storage {

DiscussDatabase::DiscussDatabase(QString connectionName)
    : m_connectionName(std::move(connectionName))
{
}

QSqlDatabase DiscussDatabase::database() const
{
    return QSqlDatabase::database(m_connectionName);
}

bool DiscussDatabase::open(const QString &path)
{
    QSqlDatabase db =
        QSqlDatabase::contains(m_connectionName)
            ? QSqlDatabase::database(m_connectionName)
            : QSqlDatabase::addDatabase(QStringLiteral("QSQLITE"), m_connectionName);
    db.setDatabaseName(path);
    return db.open();
}

} // namespace buildersdiscuss::core::storage
