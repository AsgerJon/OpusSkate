# OpusSkate

**Concrete Jungle** — a single-file 3D street skateboarding game set on an
early-2000s New York City block: storefronts, brownstone stoops, a plaza
fountain, a basketball cage, a construction site and the East River.
Originally written by Opus 5.5; this fork adds a crowd-taunt move, persistent
high scores and a conventional CMake build.

C++17, SDL2 + OpenGL 3.3. No external assets — all geometry, textures, fonts,
sound effects and music are generated procedurally at startup.

## Requirements

- A C++17 compiler (GCC 9+, Clang 10+, MSVC 2019+)
- CMake 3.16+
- SDL2 development libraries
- OpenGL 3.3 capable GPU/driver

Install the dependencies on your system:

| OS | Command |
|----|---------|
| Debian/Ubuntu | `sudo apt install build-essential cmake libsdl2-dev libgl1-mesa-dev` |
| Fedora | `sudo dnf install gcc-c++ cmake SDL2-devel mesa-libGL-devel` |
| Arch | `sudo pacman -S base-devel cmake sdl2 glu` |
| macOS (Homebrew) | `brew install cmake sdl2` |
| Windows (vcpkg) | `vcpkg install sdl2:x64-windows` then use the vcpkg toolchain (see below) |

## Build from source

```sh
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel
```

The game binary is `build/opus-skate`.

### Install

```sh
sudo cmake --install build            # default prefix: /usr/local
# or a custom prefix:
cmake --install build --prefix ~/.local
```

This installs the `opus-skate` binary to `<prefix>/bin` and the license to
`<prefix>/share/licenses/opus-skate`.

### Windows (vcpkg toolchain)

```powershell
cmake -S . -B build -DCMAKE_TOOLCHAIN_FILE=C:\vcpkg\scripts\buildsystems\vcpkg.cmake
cmake --build build --config Release
```

## Run

```sh
opus-skate                 # or ./build/opus-skate from the build tree
```

Command-line options: `--fullscreen`, `--mute`, `--res 1600x900`, `--play`,
`--title`, `--nohud`, `--nohelp`, `--tricks`, `--cam N`, `--pos x,z,yaw`,
`--speed v`, `--keys "0-120:W,60-80:SPACE"` (scripted input),
`--shot out.ppm --frames N` (headless screenshot), `--help`.

## Controls

Press **H** in-game for the full controls and trick list. Summary:

- **W/Up** push, **S/Down** brake, **A/D** steer / spin / balance
- **Space** ollie (hold to crouch, release to pop)
- **J or Z + direction** flip tricks, **K or X + direction** grabs (hold, let go to land)
- **L or C + direction** grind/slide near rails and ledges
- **I or Shift** manual / nose manual — links combos
- **G** taunt the crowd (3+ onlookers heckling back = CROWD WORK bonus points)
- **T** 2-minute session, **R** reset, **V** camera, **M** music, **Esc** pause, **F11** fullscreen

Collect the floating **S-K-A-T-E** letters for bonus points. Your all-time
best score is saved between runs.

## Project layout

```
CMakeLists.txt          build definition (SDL2 + OpenGL, install rules)
src/skate.cpp           the entire game (single translation unit)
.github/workflows/      CI build on Linux and macOS
LICENSE                 MIT
```

## License

MIT — see [LICENSE](LICENSE).
