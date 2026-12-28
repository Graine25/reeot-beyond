#---------------------------------------------------------------------------------------
# CMakeLists.txt
#
# Builds Beyond into the folder <build>/mods/reeot_beyond.
#
# WHAT HAPPENS IN A BUILD
#      content/      mod.toml, the shader, the cards and the picture of the wings
#      all together  reeot_pack writes reeot_beyond.pkz, with mod.toml beside it
#
#      The mod has no code. The game compiles the shader on the PC of the player.
#
# HOW TO USE IT
#      cmake -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
#      cmake --build build
#
#      -DREEOT_DIR=<folder>       The source of the game with its modding kit
#      -DREEOT_MODS_DIR=<folder>  The folder `mods` of your game. Every build then copies
#                                 the mod there
#
# Beyond, a mod for EdgeOfTimeRecomp's 2.0 update.
#---------------------------------------------------------------------------------------

cmake_minimum_required(VERSION 3.25)
project(reeot_beyond LANGUAGES C CXX)

set(REEOT_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../reeot-ssse" CACHE PATH
    "The source of the game")
if (NOT EXISTS "${REEOT_DIR}/modding/CMakeLists.txt")
  message(FATAL_ERROR "Set REEOT_DIR to the source of the game, which has the modding kit")
endif ()
if (NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
  set(CMAKE_BUILD_TYPE Release)
endif ()

# The modding kit: its tools and reeot_add_mod()
add_subdirectory("${REEOT_DIR}/modding" modding)

#---------------------------------------------------------------------------------------
# Name: reeot_add_mod()
# Desc: Makes a mod of the folder content. The word is its id, the same as in mod.toml.
#---------------------------------------------------------------------------------------
reeot_add_mod(reeot_beyond)
