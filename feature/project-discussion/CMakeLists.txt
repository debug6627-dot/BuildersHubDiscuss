add_library(buildersdiscuss_feature_project_discussion SHARED
    include/buildersdiscuss/feature/projectdiscussion/ProjectDiscussionFeature.h
    src/ProjectDiscussionFeature.cpp
)

add_library(buildersdiscuss::FeatureProjectDiscussion ALIAS buildersdiscuss_feature_project_discussion)

target_include_directories(buildersdiscuss_feature_project_discussion
    PUBLIC
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
        $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
)

set_source_files_properties(qml/Feature/ProjectDiscussion/ProjectDiscussionScreen.qml
    PROPERTIES
        QT_RESOURCE_ALIAS ProjectDiscussionScreen.qml
)

qt_add_qml_module(buildersdiscuss_feature_project_discussion
    URI Feature.ProjectDiscussion
    VERSION 1.0
    OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/qml/Feature/ProjectDiscussion
    IMPORTS
        TARGET buildersdiscuss_core_ui
    QML_FILES
        qml/Feature/ProjectDiscussion/ProjectDiscussionScreen.qml
)

target_link_libraries(buildersdiscuss_feature_project_discussion
    PUBLIC
        Qt::Core
        Qt::Qml
        Qt::Quick
        Qt::QuickControls2
        buildersdiscuss_core_models
        buildersdiscuss_core_domain
        buildersdiscuss_core_ui
)
