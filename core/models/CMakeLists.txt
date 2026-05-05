add_library(buildersdiscuss_core_models SHARED
    include/buildersdiscuss/core/models/UserSummary.h
    include/buildersdiscuss/core/models/ProjectSummary.h
    include/buildersdiscuss/core/models/ConversationSummary.h
    include/buildersdiscuss/core/models/Message.h
    src/UserSummary.cpp
    src/ProjectSummary.cpp
    src/ConversationSummary.cpp
    src/Message.cpp
)

add_library(buildersdiscuss::CoreModels ALIAS buildersdiscuss_core_models)

target_include_directories(buildersdiscuss_core_models
    PUBLIC
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
        $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
)

target_link_libraries(buildersdiscuss_core_models
    PUBLIC Qt::Core
)

