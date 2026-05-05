add_library(buildersdiscuss_core_domain SHARED
    include/buildersdiscuss/core/domain/AuthSessionRepository.h
    include/buildersdiscuss/core/domain/ConversationRepository.h
    include/buildersdiscuss/core/domain/MessageRepository.h
    include/buildersdiscuss/core/domain/ProjectContextRepository.h
    src/DomainRepositories.cpp
)

add_library(buildersdiscuss::CoreDomain ALIAS buildersdiscuss_core_domain)

target_include_directories(buildersdiscuss_core_domain
    PUBLIC
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
        $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
)

target_link_libraries(buildersdiscuss_core_domain
    PUBLIC
        Qt::Core
        buildersdiscuss_core_models
)

