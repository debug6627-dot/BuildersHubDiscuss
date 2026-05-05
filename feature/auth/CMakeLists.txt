add_library(buildersdiscuss_feature_auth SHARED
    include/buildersdiscuss/feature/auth/AuthFeature.h
    src/AuthFeature.cpp
)

add_library(buildersdiscuss::FeatureAuth ALIAS buildersdiscuss_feature_auth)

target_include_directories(buildersdiscuss_feature_auth
    PUBLIC
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
        $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
)

set_source_files_properties(qml/Feature/Auth/AuthScreen.qml
    PROPERTIES
        QT_RESOURCE_ALIAS AuthScreen.qml
)

qt_add_qml_module(buildersdiscuss_feature_auth
    URI Feature.Auth
    VERSION 1.0
    OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/qml/Feature/Auth
    IMPORTS
        TARGET buildersdiscuss_core_ui
    QML_FILES
        qml/Feature/Auth/AuthScreen.qml
)

target_link_libraries(buildersdiscuss_feature_auth
    PUBLIC
        Qt::Core
        Qt::Qml
        Qt::Quick
        Qt::QuickControls2
        buildersdiscuss_core_domain
        buildersdiscuss_core_ui
)
