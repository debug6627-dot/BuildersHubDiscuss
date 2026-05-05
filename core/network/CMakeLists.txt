add_library(buildersdiscuss_core_network SHARED
    include/buildersdiscuss/core/network/AuthTokenProvider.h
    include/buildersdiscuss/core/network/BuildersApiClient.h
    include/buildersdiscuss/core/network/RealtimeClient.h
    src/AuthTokenProvider.cpp
    src/BuildersApiClient.cpp
    src/RealtimeClient.cpp
)

add_library(buildersdiscuss::CoreNetwork ALIAS buildersdiscuss_core_network)

target_include_directories(buildersdiscuss_core_network
    PUBLIC
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
        $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
)

target_link_libraries(buildersdiscuss_core_network
    PUBLIC
        Qt::Core
        Qt::Network
        Qt::WebSockets
)

