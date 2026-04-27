cmake_minimum_required(VERSION 3.16)
project(boukenshagatari)

set(CMAKE_CXX_STANDARD 17)

option(BUILD_VITA "Build for PS Vita" OFF)

include_directories(head)

file(GLOB_RECURSE NOARCH_SRC src/noarch/*.cpp)

if(BUILD_VITA)
    message(STATUS "Building for PS Vita")

    include("$ENV{VITASDK}/share/vita.toolchain.cmake" REQUIRED)

    file(GLOB_RECURSE PLATFORM_SRC src/vita/*.cpp)

    set(VITA_APP_NAME "Boukenshagatari")
    set(VITA_TITLEID  "NEMIKO002")
    set(VITA_VERSION  "01.00")

    set(VITA_MKSFOEX_FLAGS "${VITA_MKSFOEX_FLAGS} -d PARENTAL_LEVEL=1")

    set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -Wall")
    set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -std=c++11")
    set(CMAKE_EXPORT_COMPILE_COMMANDS 1)

    add_executable(${PROJECT_NAME}
        ${NOARCH_SRC}
        ${PLATFORM_SRC}
    )

    target_link_libraries(${PROJECT_NAME}
        SceLibKernel_stub
        SceDisplay_stub
        SceGxm_stub
        SceCtrl_stub
        SceAudio_stub
        SceNet_stub
        SceNetCtl_stub
        SceAppUtil_stub
        SceAppMgr_stub
    )

    vita_create_self(${PROJECT_NAME}.self ${PROJECT_NAME})
    vita_create_vpk(${PROJECT_NAME}.vpk ${VITA_TITLEID} ${PROJECT_NAME}.self
      VERSION ${VITA_VERSION}
      NAME ${VITA_APP_NAME}
      FILE sce_sys/icon0.png sce_sys/icon0.png
      FILE sce_sys/livearea/contents/bg.png sce_sys/livearea/contents/bg.png
      FILE sce_sys/livearea/contents/startup.png sce_sys/livearea/contents/startup.png
      FILE sce_sys/livearea/contents/template.xml sce_sys/livearea/contents/template.xml
      FILE data/Sans.ttf data/Sans.ttf
    )

else()
    message(STATUS "Building for PC (Linux)")

    find_package(SDL2 REQUIRED)

    file(GLOB_RECURSE PLATFORM_SRC src/pc/*.cpp)

    add_executable(${PROJECT_NAME}
        ${NOARCH_SRC}
        ${PLATFORM_SRC}
    )

    target_include_directories(${PROJECT_NAME} PRIVATE ${SDL2_INCLUDE_DIRS})

    target_link_libraries(${PROJECT_NAME}
        SDL2
        pthread
    )

endif()
