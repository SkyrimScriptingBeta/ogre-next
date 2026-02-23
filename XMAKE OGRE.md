# Ogre-Next 4.0.0 xmake Build Configuration

Static library build with D3D11 renderer for Windows x64.

## Quick Start

```bash
cd C:\Code\mrowr\OGRECave\ogre-next

# Build all targets
xmake build -a

# Build individual targets
xmake build ogre-main
xmake build ogre-d3d11
xmake build ogre-hlms-pbs
xmake build ogre-hlms-unlit
xmake build ogre-overlay
```

## Built Libraries

| Target | Output | Description |
|--------|--------|-------------|
| `ogre-main` | `ogre-main.lib` | Core library (~300 source files) |
| `ogre-d3d11` | `ogre-d3d11.lib` | Direct3D 11 RenderSystem |
| `ogre-hlms-common` | `ogre-hlms-common.lib` | Shared HLMS infrastructure |
| `ogre-hlms-pbs` | `ogre-hlms-pbs.lib` | Physically Based Shading |
| `ogre-hlms-unlit` | `ogre-hlms-unlit.lib` | Unlit materials |
| `ogre-overlay` | `ogre-overlay.lib` | UI/text overlay with FreeType |

Output location: `build/windows/x64/release/`

## Dependencies

Managed via xmake packages:

| Package | Purpose |
|---------|---------|
| `zlib` | Compression |
| `zziplib` | ZIP archive support |
| `freeimage` | Image codecs (PNG, JPEG, etc.) |
| `freetype` | Font rendering (Overlay component) |
| `rapidjson` | HLMS JSON material parsing |

## Configuration Files

### OgreBuildSettings.h

Located at `OgreMain/include/OgreBuildSettings.h`, this replaces the CMake-generated header.

Key settings:
- `OGRE_STATIC_LIB` - Static library build
- `OGRE_BUILD_RENDERSYSTEM_D3D11` - D3D11 renderer enabled
- `OGRE_BUILD_COMPONENT_HLMS_PBS` - PBS HLMS enabled
- `OGRE_BUILD_COMPONENT_HLMS_UNLIT` - Unlit HLMS enabled
- `OGRE_BUILD_COMPONENT_OVERLAY` - Overlay component enabled
- `OGRE_THREAD_PROVIDER 4` - std::thread threading
- `OGRE_MEMORY_ALLOCATOR 0` - Standard allocator (no custom operators)
- `OGRE_USE_SIMD 1` - SSE2 SIMD enabled

Disabled features:
- STBI, PVRTC, ETC, ASTC codecs
- AMD AGS extension
- TBB scheduler
- RenderDoc integration

### xmake.lua

Main build configuration with 6 static library targets.

## Platform-Specific Exclusions

Files excluded for MSVC/Windows builds:

| File | Reason |
|------|--------|
| `OgreSearchOps.cpp` | POSIX-only (uses dirent.h) |
| `OgreAPKZipArchive.cpp` | Android-only |
| `OgreMinGWSupport.cpp` | MinGW-only |
| `OgreConfigDialogWinRT.cpp` | WinRT-only |
| `OgreErrorDialogWinRT.cpp` | WinRT-only |
| `Math/Array/NEON/**` | ARM NEON (we use SSE2) |
| `Math/Array/C/**` | Fallback (we use SSE2) |

## Threading Configuration

For Windows with std::thread (`OGRE_THREAD_PROVIDER=4`):

Included files:
- `OgreBarrierWin.cpp`
- `OgreLightweightMutexWin.cpp`
- `OgreThreadsWin.cpp`
- `OgreWaitableEvent.cpp`
- `OgreSemaphore.cpp`
- `OgreDefaultWorkQueueStandard.cpp`

## System Libraries

D3D11 target links:
- `d3d11.lib`
- `dxgi.lib`
- `d3dcompiler.lib`
- `dxguid.lib`

Core target links:
- `ws2_32.lib`

## Known Issues & Workarounds

### Memory Allocator (OGRE_MEMORY_ALLOCATOR = 0)

Set to 0 (disabled) instead of 1 (standard) to avoid a compilation error with MSVC.

The issue: `EmitterDefData` uses protected inheritance from `ParticleEmitter`, which inherits from `OgreAllocatedObj`. With custom allocators enabled, `operator delete` becomes protected, causing:

```
error C2247: 'operator delete' not accessible because 'EmitterDefData' uses 'protected' to inherit from 'ParticleEmitter'
```

Setting `OGRE_MEMORY_ALLOCATOR 0` makes `OgreAllocatedObj` an empty class without custom operators, avoiding this issue.

### NOMINMAX Warnings

The Threading files define `NOMINMAX` which may conflict with xmake's definition. These warnings are harmless.

## Using in Another Project

To use these libraries in your xmake project:

```lua
-- In your xmake.lua
includes("C:/Code/mrowr/OGRECave/ogre-next/xmake.lua")

target("my-app")
    set_kind("binary")
    add_deps("ogre-main", "ogre-d3d11", "ogre-hlms-pbs", "ogre-overlay")
    add_files("src/*.cpp")
```

Or link directly to the built libraries:

```lua
target("my-app")
    set_kind("binary")
    add_includedirs("C:/Code/mrowr/OGRECave/ogre-next/OgreMain/include")
    add_includedirs("C:/Code/mrowr/OGRECave/ogre-next/RenderSystems/Direct3D11/include")
    add_includedirs("C:/Code/mrowr/OGRECave/ogre-next/Components/Hlms/Pbs/include")
    add_linkdirs("C:/Code/mrowr/OGRECave/ogre-next/build/windows/x64/release")
    add_links("ogre-main", "ogre-d3d11", "ogre-hlms-pbs", "ogre-overlay")
    add_syslinks("d3d11", "dxgi", "d3dcompiler", "dxguid", "ws2_32")
```

## Build Time

Full rebuild: ~30 seconds on a modern system with parallel compilation.
