add_library(buildersdiscuss_feature_direct_message SHARED
    include/buildersdiscuss/feature/directmessage/DirectMessageFeature.h
    src/DirectMessageFeature.cpp
)

add_library(buildersdiscuss::FeatureDirectMessage ALIAS buildersdiscuss_feature_direct_message)

target_include_directories(buildersdiscuss_feature_direct_message
    PUBLIC
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
        $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
)

set_source_files_properties(qml/Feature/DirectMessage/DirectMessageScreen.qml
    PROPERTIES
        QT_RESOURCE_ALIAS DirectMessageScreen.qml
)

qt_add_qml_module(buildersdiscuss_feature_direct_message
    URI Feature.DirectMessage
    VERSION 1.0
    OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/qml/Feature/DirectMessage
    IMPORTS
        TARGET buildersdiscuss_core_ui
    QML_FILES
        qml/Feature/DirectMessage/DirectMessageScreen.qml
)

target_link_libraries(buildersdiscuss_feature_direct_message
    PUBLIC
        Qt::Core
        Qt::Qml
        Qt::Quick
        Qt::QuickControls2
        buildersdiscuss_core_models
        buildersdiscuss_core_domain
        buildersdiscuss_core_ui
)
