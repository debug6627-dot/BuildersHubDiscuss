add_library(buildersdiscuss_feature_conversations SHARED
    include/buildersdiscuss/feature/conversations/ConversationsFeature.h
    src/ConversationsFeature.cpp
)

add_library(buildersdiscuss::FeatureConversations ALIAS buildersdiscuss_feature_conversations)

target_include_directories(buildersdiscuss_feature_conversations
    PUBLIC
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
        $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
)

set_source_files_properties(qml/Feature/Conversations/ConversationListScreen.qml
    PROPERTIES
        QT_RESOURCE_ALIAS ConversationListScreen.qml
)

qt_add_qml_module(buildersdiscuss_feature_conversations
    URI Feature.Conversations
    VERSION 1.0
    OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/qml/Feature/Conversations
    IMPORTS
        TARGET buildersdiscuss_core_ui
    QML_FILES
        qml/Feature/Conversations/ConversationListScreen.qml
)

target_link_libraries(buildersdiscuss_feature_conversations
    PUBLIC
        Qt::Core
        Qt::Qml
        Qt::Quick
        Qt::QuickControls2
        buildersdiscuss_core_models
        buildersdiscuss_core_domain
        buildersdiscuss_core_ui
)
