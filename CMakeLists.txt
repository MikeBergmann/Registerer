cmake_minimum_required(VERSION 3.16)

project(Registerer LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.4 REQUIRED COMPONENTS Widgets)

# Turns on AUTOMOC/AUTOUIC/AUTORCC and the usual output layout.
qt_standard_project_setup()

qt_add_executable(Registerer WIN32 MACOSX_BUNDLE
  main.cpp
  mainwindow.cpp
  mainwindow.h
  mainwindow.ui
  bitformat.h
)

if(WIN32)
  target_sources(Registerer PRIVATE packaging/registerer.rc)
endif()

if(APPLE)
  set(_icns "${CMAKE_SOURCE_DIR}/packaging/icon.icns")
  target_sources(Registerer PRIVATE "${_icns}")
  set_source_files_properties("${_icns}" PROPERTIES MACOSX_PACKAGE_LOCATION Resources)
  set_target_properties(Registerer PROPERTIES
    MACOSX_BUNDLE_ICON_FILE icon.icns
    MACOSX_BUNDLE_GUI_IDENTIFIER de.mdb977.registerer)
endif()

target_link_libraries(Registerer PRIVATE Qt6::Widgets)

# Version from git: "v1.2.3" on a tag, "v1.2.3-5-g7d1a75e" after it. Re-run configure to refresh it.
set(REGISTERER_VERSION "0.0.0")
find_package(Git QUIET)
if(GIT_FOUND)
  execute_process(
    COMMAND "${GIT_EXECUTABLE}" describe --tags --match "v[0-9]*"
    WORKING_DIRECTORY "${CMAKE_SOURCE_DIR}"
    OUTPUT_VARIABLE _ver OUTPUT_STRIP_TRAILING_WHITESPACE
    RESULT_VARIABLE _res ERROR_QUIET)
  if(_res EQUAL 0)
    string(REGEX REPLACE "^v" "" REGISTERER_VERSION "${_ver}")
  endif()
endif()
message(STATUS "Registerer version: ${REGISTERER_VERSION}")
# Plain-text copy for the Windows installer script.
file(WRITE "${CMAKE_BINARY_DIR}/version.txt" "${REGISTERER_VERSION}\n")

# Packaging: `cpack` makes a .deb on Linux and a .dmg on macOS (a bundle, installed to the root).
# On Windows the installer is built from windeployqt output with installer.iss (see release.yml).
install(
  TARGETS Registerer
  RUNTIME DESTINATION bin
  BUNDLE DESTINATION .
)
if(UNIX AND NOT APPLE)
  install(FILES packaging/registerer.desktop DESTINATION share/applications)
  install(FILES packaging/icon.png DESTINATION share/pixmaps RENAME registerer.png)
  install(FILES LICENSE.txt DESTINATION share/doc/registerer RENAME copyright)
endif()

set(CPACK_PACKAGE_NAME registerer)
set(CPACK_PACKAGE_CONTACT "Mike Bergmann <Mike@mdb977.de>")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "Hex/Bin/Dec converter for hardware registers")
set(CPACK_PACKAGE_VERSION "${REGISTERER_VERSION}")
if(NOT CPACK_PACKAGE_VERSION MATCHES "^[0-9]")
  set(CPACK_PACKAGE_VERSION "0.0.0")
endif()
set(CPACK_STRIP_FILES ON)
if(APPLE)
  set(CPACK_GENERATOR DragNDrop)
elseif(UNIX)
  set(CPACK_GENERATOR DEB)
  set(CPACK_DEBIAN_PACKAGE_SECTION utils)
  set(CPACK_DEBIAN_PACKAGE_SHLIBDEPS ON)
  set(CPACK_DEBIAN_FILE_NAME DEB-DEFAULT)
endif()
include(CPack)

# Tests for the Qt-free display logic; needs no Qt and no display.
enable_testing()
find_package(GTest REQUIRED)
add_executable(bitformat_test bitformat_test.cpp)
target_link_libraries(bitformat_test PRIVATE GTest::gtest_main)
include(GoogleTest)
gtest_discover_tests(bitformat_test)
