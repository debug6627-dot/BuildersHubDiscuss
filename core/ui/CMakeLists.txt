add_library(buildersdiscuss_core_ui SHARED)

add_library(buildersdiscuss::CoreUi ALIAS buildersdiscuss_core_ui)

set_source_files_properties(qml/Core/Ui/Palette.qml
    PROPERTIES
        QT_QML_SINGLETON_TYPE TRUE
        QT_RESOURCE_ALIAS Palette.qml
)

set_source_files_properties(qml/Core/Ui/NavItem.qml
    PROPERTIES
        QT_RESOURCE_ALIAS NavItem.qml
)

set_source_files_properties(qml/Core/Ui/Avatar.qml
    PROPERTIES
        QT_RESOURCE_ALIAS Avatar.qml
)

set_source_files_properties(qml/Core/Ui/MessageBubble.qml
    PROPERTIES
        QT_RESOURCE_ALIAS MessageBubble.qml
)

set_source_files_properties(qml/Core/Ui/UnreadBadge.qml
    PROPERTIES
        QT_RESOURCE_ALIAS UnreadBadge.qml
)

qt_add_qml_module(buildersdiscuss_core_ui
    URI Core.Ui
    VERSION 1.0
    OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/qml/Core/Ui
    QML_FILES
        qml/Core/Ui/Palette.qml
        qml/Core/Ui/NavItem.qml
        qml/Core/Ui/Avatar.qml
        qml/Core/Ui/MessageBubble.qml
        qml/Core/Ui/UnreadBadge.qml
)

target_link_libraries(buildersdiscuss_core_ui
    PUBLIC
        Qt::Core
        Qt::Qml
        Qt::Quick
        Qt::QuickControls2
)
