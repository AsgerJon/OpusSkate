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
| Arch | `sudo pacman -S base-devel cmake sdl2 libglvnd` — or use the included `PKGBUILD` (see below) |
| macOS (Homebrew) | `brew install cmake sdl2` |
| Windows (vcpkg) | `vcpkg install sdl2:x64-windows` then use the vcpkg toolchain (see below) |

## Download (double-click installers)

On tagged releases, CI attaches ready-to-run builds to the
[Releases](https://github.com/AsgerJon/OpusSkate/releases) page:

- **Windows**: `OpusSkate-Setup.exe` (Inno Setup installer: Start Menu + desktop
  shortcut + uninstaller) or a portable zip. Double-click the exe — no terminal.
  Note: the build is unsigned, so the first run triggers SmartScreen's
  "Windows protected your PC" — click **More info → Run anyway**.
- **macOS**: `OpusSkate-macOS.dmg` (universal arm64 + x86_64). Double-click the
  dmg, drag **OpusSkate** into Applications. The build is **unsigned** (no $99
  Apple Developer fee), so the first launch may show a Gatekeeper warning —
  right-click the app and choose **Open**, or allow it under
  System Settings → Privacy & Security.

Every release also ships a **`SHA256SUMS`** file listing the SHA-256 hash of
each binary. Verify a download before running it:

```powershell
# Windows (PowerShell)
Get-FileHash .\OpusSkate-Setup.exe -Algorithm SHA256   # compare with SHA256SUMS
```

```sh
# Linux / macOS
sha256sum -c SHA256SUMS
```

## Build from source

```sh
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel
```

The game binary is `build/opus-skate`.

### Arch Linux (PKGBUILD / AUR-style)

The repo ships a `PKGBUILD`, so on Arch you can build and install it the
native way (dependencies resolved automatically):

```sh
git clone https://github.com/AsgerJon/OpusSkate.git && cd OpusSkate
makepkg -si          # builds with cmake and installs opus-skate to /usr/bin
```

For an AUR submission, generate the metadata next to it:

```sh
makepkg --printsrcinfo > .SRCINFO
```

### Install

```sh
sudo cmake --install build            # default prefix: /usr/local
# or a custom prefix:
cmake --install build --prefix ~/.local
```

This installs the `opus-skate` binary to `<prefix>/bin` and the license to
`<prefix>/share/licenses/opus-skate`.

### macOS (Homebrew)

```sh
brew install cmake sdl2
git clone https://github.com/AsgerJon/OpusSkate.git && cd OpusSkate
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release -DCMAKE_PREFIX_PATH="$(brew --prefix)"
cmake --build build --parallel
./build/opus-skate
```

### Windows (vcpkg toolchain)

```powershell
# one-time: install vcpkg
git clone https://github.com/microsoft/vcpkg.git C:\vcpkg
C:\vcpkg\bootstrap-vcpkg.bat

# build the game (vcpkg.json manifest installs SDL2 automatically)
git clone https://github.com/AsgerJon/OpusSkate.git && cd OpusSkate
C:\vcpkg\vcpkg.exe install --triplet x64-windows
cmake -S . -B build -DCMAKE_TOOLCHAIN_FILE=C:\vcpkg\scripts\buildsystems\vcpkg.cmake
cmake --build build --config Release
.\build\Release\opus-skate.exe
```

To make your own `setup.exe` locally, install [Inno Setup 6](https://jrsoftware.org/isdl.php)
and run `ISCC.exe /DStagingDir=<dir with opus-skate.exe + SDL2.dll> packaging\windows\installer.iss`.

(With MSYS2/MinGW instead of vcpkg: `pacman -S mingw-w64-x86_64-SDL2 mingw-w64-x86_64-cmake`,
then build with the generic CMake commands above.)

### Windows via Chocolatey

Release builds also produce an `opusskate.<version>.nupkg`. Two ways to install:

1. **This repo's own feed** (GitHub Packages, published automatically on tags) —
   needs a GitHub PAT with `read:packages` even for a public repo:
   ```powershell
   choco source add -n opus-skate -s "https://nuget.pkg.github.com/AsgerJon/" -u <your-github-username> -p <PAT>
   choco install opusskate -y
   ```
2. **Community Chocolatey feed** (`choco install opusskate`): the package files
   live in `packaging/chocolatey/` and are submitted as a PR to
   [chocolatey-community/chocolatey-packages](https://github.com/chocolatey-community/chocolatey-packages)
   — Chocolatey doesn't accept direct pushes, it's PR-reviewed.

Or grab the `.nupkg` from the Releases page and install locally:
`choco install opusskate --source . -y`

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
vcpkg.json              Windows dependency manifest (vcpkg install)
PKGBUILD                Arch Linux package recipe (makepkg / AUR)
packaging/windows/      Inno Setup script -> OpusSkate-Setup.exe
packaging/macos/        Info.plist for the unsigned OpusSkate.app bundle
packaging/chocolatey/   Chocolatey package (nuspec + install script -> nupkg)
src/skate.cpp           the entire game (single translation unit)
.github/workflows/      CI: build checks (Linux/macOS) + release installer (Windows)
LICENSE                 MIT
```

## License

MIT — see [LICENSE](LICENSE).
