cmake_minimum_required(VERSION 3.16)
project(OpusSkate VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

if(NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE Release CACHE STRING "Build type" FORCE)
endif()

# --- SDL2: prefer the CMake package config (vcpkg, Homebrew, distro packages),
# --- then pkg-config (sdl2.pc), then the sdl2-config script.
find_package(SDL2 QUIET)
if(TARGET SDL2::SDL2)
    set(OPUS_SDL2_LIBS SDL2::SDL2)
    if(TARGET SDL2::SDL2main)
        list(PREPEND OPUS_SDL2_LIBS SDL2::SDL2main)
    endif()
else()
    find_package(PkgConfig QUIET)
    if(PKG_CONFIG_FOUND)
        pkg_check_modules(SDL2_PC QUIET IMPORTED_TARGET sdl2)
    endif()
    if(TARGET PkgConfig::SDL2)
        set(OPUS_SDL2_LIBS PkgConfig::SDL2)
    else()
        find_program(SDL2_CONFIG_EXECUTABLE NAMES sdl2-config REQUIRED)
        execute_process(COMMAND ${SDL2_CONFIG_EXECUTABLE} --cflags
                        OUTPUT_VARIABLE SDL2_CFLAGS OUTPUT_STRIP_TRAILING_WHITESPACE)
        execute_process(COMMAND ${SDL2_CONFIG_EXECUTABLE} --libs
                        OUTPUT_VARIABLE SDL2_LIBS OUTPUT_STRIP_TRAILING_WHITESPACE)
        separate_arguments(SDL2_CFLAGS_LIST NATIVE_COMMAND "${SDL2_CFLAGS}")
        separate_arguments(SDL2_LIBS_LIST NATIVE_COMMAND "${SDL2_LIBS}")
        add_library(sdl2_config_fallback INTERFACE)
        target_compile_options(sdl2_config_fallback INTERFACE ${SDL2_CFLAGS_LIST})
        target_link_options(sdl2_config_fallback INTERFACE ${SDL2_LIBS_LIST})
        set(OPUS_SDL2_LIBS sdl2_config_fallback)
    endif()
endif()

find_package(OpenGL REQUIRED)

add_executable(opus-skate src/skate.cpp)
target_link_libraries(opus-skate PRIVATE ${OPUS_SDL2_LIBS} OpenGL::GL)
if(MSVC)
    target_compile_options(opus-skate PRIVATE /W3)
else()
    target_compile_options(opus-skate PRIVATE -Wall)
endif()

if(APPLE)
    # Produce a double-clickable OpusSkate.app on macOS. The release CI bundles
    # SDL2 into Contents/Frameworks; locally the Homebrew prefixes in the rpath
    # let the app find libSDL2.
    set_target_properties(opus-skate PROPERTIES
        MACOSX_BUNDLE TRUE
        MACOSX_BUNDLE_BUNDLE_NAME "OpusSkate"
        MACOSX_BUNDLE_INFO_PLIST "${CMAKE_SOURCE_DIR}/packaging/macos/Info.plist")
    set(CMAKE_INSTALL_RPATH "@loader_path/../Frameworks" "/opt/homebrew/lib" "/usr/local/lib")
endif()

include(GNUInstallDirs)
install(TARGETS opus-skate
        RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
        BUNDLE  DESTINATION .)
install(FILES LICENSE DESTINATION ${CMAKE_INSTALL_DATAROOTDIR}/licenses/${PROJECT_NAME})
