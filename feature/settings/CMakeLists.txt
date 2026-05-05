add_library(buildersdiscuss_feature_settings SHARED
    include/buildersdiscuss/feature/settings/SettingsFeature.h
    src/SettingsFeature.cpp
)

add_library(buildersdiscuss::FeatureSettings ALIAS buildersdiscuss_feature_settings)

target_include_directories(buildersdiscuss_feature_settings
    PUBLIC
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
        $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
)

set_source_files_properties(qml/Feature/Settings/SettingsScreen.qml
    PROPERTIES
        QT_RESOURCE_ALIAS SettingsScreen.qml
)

qt_add_qml_module(buildersdiscuss_feature_settings
    URI Feature.Settings
    VERSION 1.0
    OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/qml/Feature/Settings
    IMPORTS
        TARGET buildersdiscuss_core_ui
    QML_FILES
        qml/Feature/Settings/SettingsScreen.qml
)

target_link_libraries(buildersdiscuss_feature_settings
    PUBLIC
        Qt::Core
        Qt::Qml
        Qt::Quick
        Qt::QuickControls2
        buildersdiscuss_core_domain
        buildersdiscuss_core_ui
)
