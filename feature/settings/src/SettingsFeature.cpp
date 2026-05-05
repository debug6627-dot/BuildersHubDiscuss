#include "buildersdiscuss/feature/settings/SettingsFeature.h"

namespace buildersdiscuss::feature::settings {

QStringList SettingsFeature::sections() const
{
    return {
        QStringLiteral("Account"),
        QStringLiteral("Notifications"),
        QStringLiteral("Storage"),
        QStringLiteral("About"),
    };
}

} // namespace buildersdiscuss::feature::settings

