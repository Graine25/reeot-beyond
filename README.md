# Beyond

A mod for EdgeOfTimeRecomp's 2.0 update. Two suits with comic shaders and shadows, with adjustable framereates (default 18 steps).

Both are in the **Bonus Gallery**, at the end of **Amazing's Suits** and **2099's Suits**. Their settings are in
**Options > Mods**.

## Install

Put the folder `reeot_beyond` into the folder `mods` of the game.

## Build

```powershell
cmake -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DREEOT_DIR=<source of the game>
cmake --build build
```

The mod is then in `build/mods/reeot_beyond`. It takes the suits from the game of whoever plays it.

This mod accesses content from the original game, hence the build process requires you to extract the necessary content before building.

```powershell
cmake -B build -DREEOT_GAME_DATA=<folder of your game>
cmake --build build --target extract
cmake --build build
```

[extract/main.cpp](extract/main.cpp) puts the models, textures and surfaces into [assets](assets), and
[src/main.cpp](src/main.cpp) makes the pak from there. A file that you changed stays. Delete it to get the original back.

What is in `assets` belongs to the owner of the game. Keep it, and the mod that you build with it, to yourself.
