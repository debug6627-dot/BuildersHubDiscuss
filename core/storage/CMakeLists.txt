add_library(buildersdiscuss_core_storage SHARED
    include/buildersdiscuss/core/storage/DiscussDatabase.h
    include/buildersdiscuss/core/storage/PendingMessageOutbox.h
    include/buildersdiscuss/core/storage/UnreadStateStore.h
    src/DiscussDatabase.cpp
    src/PendingMessageOutbox.cpp
    src/UnreadStateStore.cpp
)

add_library(buildersdiscuss::CoreStorage ALIAS buildersdiscuss_core_storage)

target_include_directories(buildersdiscuss_core_storage
    PUBLIC
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
        $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
)

target_link_libraries(buildersdiscuss_core_storage
    PUBLIC
        Qt::Core
        Qt::Sql
        buildersdiscuss_core_models
)

