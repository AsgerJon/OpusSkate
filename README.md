# OpusSkate
C++ Skate Game by Opus 5.5

"Concrete Jungle" — a single-file 3D street skateboarding game set on an early-2000s
NYC block. C++17 + SDL2 + OpenGL 3.3, no external assets (everything is procedural).

## Build
    Linux  : g++ -O2 -std=c++17 skate.cpp -o skate $(sdl2-config --cflags --libs) -lGL
    macOS  : clang++ -O2 -std=c++17 skate.cpp -o skate $(sdl2-config --cflags --libs) -framework OpenGL
    Windows: g++ -O2 -std=c++17 skate.cpp -o skate.exe -lmingw32 -lSDL2main -lSDL2 -lopengl32

## Play
    ./skate                 options: --fullscreen  --mute  --res 1600x900

Press H in-game for the full controls and trick list. Collect the floating
S-K-A-T-E letters, hit the 2-minute session (T) for high scores — your
all-time best is saved between runs. Press G to taunt the crowd: if 3 or
more onlookers heckle back you get CROWD WORK bonus points (and the pigeons
will not be happy about it).
