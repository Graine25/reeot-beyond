# Beyond

A mod for EdgeOfTimeRecomp's 2.0 update. It adds two suits that look like out of a comic: bright colors, shadows of black
ink, and 18 poses in a second.

- **PBP**, the original Amazing suit, with all its torn states
- **MBO**, the original 2099 suit

Both are in the **Bonus Gallery**, at the end of **Amazing's Suits** and **2099's Suits**. Their settings are in
**Options > Mods**.

## Install

Put the folder `reeot_beyond` into the folder `mods` of the game. It needs version 2.0.12 or newer.

## Build

```powershell
cmake -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DREEOT_DIR=<source of the game>
cmake --build build
```

The mod is then in `build/mods/reeot_beyond`. It takes the suits from the game of whoever plays it.

To change the suits, take them out of your own game first:

```powershell
cmake -B build -DREEOT_GAME_DATA=<folder of your game>
cmake --build build --target extract
cmake --build build
```

[extract/main.cpp](extract/main.cpp) puts the models, textures and surfaces into [assets](assets), and
[src/main.cpp](src/main.cpp) makes the pak from there. A file that you changed stays. Delete it to get the original back.

What is in `assets` belongs to the owner of the game. Keep it, and the mod that you build with it, to yourself.
