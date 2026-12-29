cmake_minimum_required(VERSION 3.25)
project(reeot_beyond LANGUAGES C CXX)

set(REEOT_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../reeot-ssse" CACHE PATH "The source of the game")
set(REEOT_GAME_DATA "" CACHE PATH "Your game, to build the suits in assets/ into the mod")

add_subdirectory("${REEOT_DIR}/modding" modding)

# The mod.toml of the finished mod has no comments
set(manifest "${CMAKE_BINARY_DIR}/mod.toml")
set_property(DIRECTORY APPEND PROPERTY CMAKE_CONFIGURE_DEPENDS content/mod.toml)
file(READ content/mod.toml text)
string(REGEX REPLACE "\n[ \t]*#[^\n]*" "" text "\n${text}")
string(STRIP "${text}" text)
file(CONFIGURE OUTPUT "${manifest}" CONTENT "@text@\n" @ONLY)

if (REEOT_GAME_DATA)
  find_file(
    game_package BaseGameplay.pkz
    PATHS "${REEOT_GAME_DATA}" PATH_SUFFIXES Data game/Data
    NO_CACHE NO_DEFAULT_PATH REQUIRED
  )
  set(assets "${CMAKE_CURRENT_SOURCE_DIR}/assets")
  set(package "${CMAKE_BINARY_DIR}/beyond.pkz")
  set(PKZLIB_BUILD_TOOLS OFF)
  add_subdirectory("${REEOT_DIR}/thirdparty/PKZLib" pkzlib EXCLUDE_FROM_ALL)

  # Game -> assets/
  add_executable(beyond_extract EXCLUDE_FROM_ALL extract/main.cpp)
  target_link_libraries(beyond_extract PRIVATE pkzlib)
  add_custom_target(extract COMMAND beyond_extract "${game_package}" "${assets}" VERBATIM)

  # assets/ -> beyond.pkz
  add_executable(beyond src/main.cpp)
  target_link_libraries(beyond PRIVATE pkzlib)
  add_custom_target(pak COMMAND beyond "${assets}" "${package}" BYPRODUCTS "${package}" VERBATIM)

  reeot_add_mod(reeot_beyond EXTRA "${manifest}" . "${package}" suits)
  add_dependencies(reeot_beyond_pack pak)
else ()
  reeot_add_mod(reeot_beyond EXTRA "${manifest}" .)
endif ()
