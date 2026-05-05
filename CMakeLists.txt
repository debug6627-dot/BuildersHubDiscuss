cmake_minimum_required(VERSION 3.24)

project(BuildersDiscuss VERSION 0.1.0 LANGUAGES CXX)

include(GNUInstallDirs)

find_package(Qt6 6.5 REQUIRED COMPONENTS
    Core
    Gui
    Qml
    Quick
    QuickControls2
    Network
    WebSockets
    Sql
)

qt_standard_project_setup()

if(COMMAND qt_policy)
    qt_policy(SET QTP0001 NEW)
    qt_policy(SET QTP0004 NEW)
    qt_policy(SET QTP0005 NEW)
endif()

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_WINDOWS_EXPORT_ALL_SYMBOLS ON)

set(QML_IMPORT_PATH
    "${CMAKE_BINARY_DIR}/qml"
    CACHE STRING "QML import paths for Qt Creator and qmllint"
)

add_subdirectory(core/models)
add_subdirectory(core/domain)
add_subdirectory(core/network)
add_subdirectory(core/storage)
add_subdirectory(core/ui)

add_subdirectory(feature/auth)
add_subdirectory(feature/conversations)
add_subdirectory(feature/project-discussion)
add_subdirectory(feature/direct-message)
add_subdirectory(feature/settings)

add_subdirectory(app)

install(TARGETS buildersdiscuss
    BUNDLE  DESTINATION .
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
)

