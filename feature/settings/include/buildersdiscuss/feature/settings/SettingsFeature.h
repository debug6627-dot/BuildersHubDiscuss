#pragma once

#include <QStringList>

namespace buildersdiscuss::feature::settings {

class SettingsFeature
{
public:
    [[nodiscard]] QStringList sections() const;
};

} // namespace buildersdiscuss::feature::settings

