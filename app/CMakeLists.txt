qt_add_executable(buildersdiscuss
    main.cpp
)

set_source_files_properties(qml/Main.qml
    PROPERTIES
        QT_RESOURCE_ALIAS Main.qml
)

qt_add_qml_module(buildersdiscuss
    URI BuildersDiscuss.App
    VERSION 1.0
    OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/qml/BuildersDiscuss/App
    IMPORTS
        TARGET buildersdiscuss_core_ui
        TARGET buildersdiscuss_feature_auth
        TARGET buildersdiscuss_feature_conversations
        TARGET buildersdiscuss_feature_project_discussion
        TARGET buildersdiscuss_feature_direct_message
        TARGET buildersdiscuss_feature_settings
    QML_FILES
        qml/Main.qml
)

target_link_libraries(buildersdiscuss
    PRIVATE
        Qt::Core
        Qt::Gui
        Qt::Qml
        Qt::Quick
        Qt::QuickControls2
        buildersdiscuss_core_models
        buildersdiscuss_core_domain
        buildersdiscuss_core_network
        buildersdiscuss_core_storage
        buildersdiscuss_core_ui
        buildersdiscuss_feature_auth
        buildersdiscuss_feature_conversations
        buildersdiscuss_feature_project_discussion
        buildersdiscuss_feature_direct_message
        buildersdiscuss_feature_settings
)
