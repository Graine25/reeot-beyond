# Beyond

A mod for EdgeOfTimeRecomp's 2.0 update. It adds two suits that look like out of a comic: bright colors, shadows of black
ink, and 18 poses in a second.

- **PBP**, the original Amazing suit, with all its torn states
- **MBO**, the original 2099 suit

Put them on in the **Bonus Gallery**: PBP stands at the end of **Amazing's Suits**, and MBO at the end of **2099's Suits**.
The frame rate of each suit is in **Options > Mods**.

## Install

Put the folder `reeot_beyond` from the [latest release](../../releases/latest) into the folder `mods` of the game. It
needs version 2.0.11 or newer.

## Build

```powershell
cmake -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build
```

To see how it works, or to draw a suit of your own, begin with [content/mod.toml](content/mod.toml) and
[content/shaders/comic.hlsl](content/shaders/comic.hlsl).
