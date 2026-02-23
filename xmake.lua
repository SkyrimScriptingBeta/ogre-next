-- Ogre-Next 4.0.0 xmake build configuration
-- Static library build with D3D11 renderer for Windows x64

add_rules("mode.debug", "mode.release")
set_languages("c++17")

-- Dependencies
add_requires("zlib")
add_requires("zziplib")
add_requires("freeimage")
add_requires("freetype")
add_requires("rapidjson")

--------------------------------------------------------------------------------
-- ogre-main: Core library
--------------------------------------------------------------------------------
target("ogre-main")
    set_kind("static")
    set_languages("c++17")

    -- Include directories
    add_includedirs("OgreMain/include", {public = true})
    add_includedirs("OgreMain/include/Threading", {public = true})
    add_includedirs("OgreMain/include/WIN32", {public = true})

    -- Core source files
    add_files("OgreMain/src/*.cpp")

    -- Subdirectory source files
    add_files("OgreMain/src/Animation/*.cpp")
    add_files("OgreMain/src/CommandBuffer/*.cpp")
    add_files("OgreMain/src/Compositor/*.cpp")
    add_files("OgreMain/src/Compositor/Pass/*.cpp")
    add_files("OgreMain/src/Compositor/Pass/PassClear/*.cpp")
    add_files("OgreMain/src/Compositor/Pass/PassCompute/*.cpp")
    add_files("OgreMain/src/Compositor/Pass/PassDepthCopy/*.cpp")
    add_files("OgreMain/src/Compositor/Pass/PassIblSpecular/*.cpp")
    add_files("OgreMain/src/Compositor/Pass/PassMipmap/*.cpp")
    add_files("OgreMain/src/Compositor/Pass/PassQuad/*.cpp")
    add_files("OgreMain/src/Compositor/Pass/PassScene/*.cpp")
    add_files("OgreMain/src/Compositor/Pass/PassShadows/*.cpp")
    add_files("OgreMain/src/Compositor/Pass/PassStencil/*.cpp")
    add_files("OgreMain/src/Compositor/Pass/PassTargetBarrier/*.cpp")
    add_files("OgreMain/src/Compositor/Pass/PassUav/*.cpp")
    add_files("OgreMain/src/Compositor/Pass/PassWarmUp/*.cpp")
    add_files("OgreMain/src/Compute/*.cpp")
    add_files("OgreMain/src/Hash/*.cpp")
    add_files("OgreMain/src/ParticleSystem/*.cpp")
    add_files("OgreMain/src/Vao/*.cpp")

    -- Math files - Array base
    add_files("OgreMain/src/Math/Array/*.cpp")
    -- Math files - SSE2 for x64 Windows
    add_files("OgreMain/src/Math/Array/SSE2/Single/*.cpp")
    -- Math files - Simple
    add_files("OgreMain/src/Math/Simple/C/*.cpp")

    -- WIN32 platform files (excluding MinGW-specific support)
    add_files("OgreMain/src/WIN32/OgreConfigDialog.cpp")
    add_files("OgreMain/src/WIN32/OgreErrorDialog.cpp")
    add_files("OgreMain/src/WIN32/OgreFileSystemLayer.cpp")
    add_files("OgreMain/src/WIN32/OgreOptimisedUtilDirectXMath.cpp")
    add_files("OgreMain/src/WIN32/OgreTimer.cpp")

    -- Threading files for Windows + std::thread (OGRE_THREAD_PROVIDER=4)
    add_files("OgreMain/src/Threading/OgreBarrierWin.cpp")
    add_files("OgreMain/src/Threading/OgreLightweightMutexWin.cpp")
    add_files("OgreMain/src/Threading/OgreThreadsWin.cpp")
    add_files("OgreMain/src/Threading/OgreWaitableEvent.cpp")
    add_files("OgreMain/src/Threading/OgreSemaphore.cpp")
    add_files("OgreMain/src/Threading/OgreDefaultWorkQueueStandard.cpp")

    -- Exclude disabled codecs (they're in main src/ but we don't want them)
    remove_files("OgreMain/src/OgreSTBICodec.cpp")
    remove_files("OgreMain/src/OgrePVRTCCodec.cpp")
    remove_files("OgreMain/src/OgreETCCodec.cpp")
    remove_files("OgreMain/src/OgreASTCCodec.cpp")

    -- Exclude POSIX-specific files (not for Windows)
    remove_files("OgreMain/src/OgreSearchOps.cpp")
    remove_files("OgreMain/src/OgreAPKZipArchive.cpp")

    -- Exclude other platform Math implementations
    remove_files("OgreMain/src/Math/Array/NEON/**")
    remove_files("OgreMain/src/Math/Array/C/**")

    -- Exclude other platforms
    remove_files("OgreMain/src/Android/**")
    remove_files("OgreMain/src/Emscripten/**")
    remove_files("OgreMain/src/GLX/**")
    remove_files("OgreMain/src/gtk/**")
    remove_files("OgreMain/src/iOS/**")
    remove_files("OgreMain/src/OSX/**")
    remove_files("OgreMain/src/stbi/**")

    -- Exclude WinRT dialogs (we use standard Win32)
    remove_files("OgreMain/src/WIN32/OgreConfigDialogWinRT.cpp")
    remove_files("OgreMain/src/WIN32/OgreErrorDialogWinRT.cpp")

    -- Defines (OGRE_STATIC_LIB is in OgreBuildSettings.h)
    add_defines("OGRE_NONCLIENT_BUILD")
    add_defines("FREEIMAGE_LIB", {public = true})
    add_defines("_WIN32_WINNT=0x0601")  -- Windows 7+
    add_defines("NOMINMAX", {public = true})

    -- Dependencies
    add_packages("zlib", {public = true})
    add_packages("zziplib", {public = true})
    add_packages("freeimage", {public = true})
    add_packages("rapidjson", {public = true})

    -- System libraries
    add_syslinks("ws2_32")

--------------------------------------------------------------------------------
-- ogre-d3d11: Direct3D 11 RenderSystem
--------------------------------------------------------------------------------
target("ogre-d3d11")
    set_kind("static")
    set_languages("c++17")
    add_deps("ogre-main")

    -- Include directories
    add_includedirs("RenderSystems/Direct3D11/include", {public = true})

    -- Source files
    add_files("RenderSystems/Direct3D11/src/*.cpp")
    add_files("RenderSystems/Direct3D11/src/Vao/*.cpp")
    add_files("RenderSystems/Direct3D11/src/VendorExtensions/*.cpp")

    -- WIN32 windowing (not WinRT or WinUI3)
    add_files("RenderSystems/Direct3D11/src/Windowing/WIN32/OgreD3D11WindowHwnd.cpp")

    -- Defines (OGRE_STATIC_LIB is in OgreBuildSettings.h)
    add_defines("OGRE_NONCLIENT_BUILD")
    add_defines("_WIN32_WINNT=0x0601")

    -- System libraries
    add_syslinks("d3d11", "dxgi", "d3dcompiler", "dxguid")

--------------------------------------------------------------------------------
-- ogre-hlms-common: Shared HLMS infrastructure
--------------------------------------------------------------------------------
target("ogre-hlms-common")
    set_kind("static")
    set_languages("c++17")
    add_deps("ogre-main")

    -- Include directories
    add_includedirs("Components/Hlms/Common/include", {public = true})

    -- Source files
    add_files("Components/Hlms/Common/src/*.cpp")

    -- Defines (OGRE_STATIC_LIB is in OgreBuildSettings.h)
    add_defines("OGRE_NONCLIENT_BUILD")

--------------------------------------------------------------------------------
-- ogre-hlms-pbs: Physically Based Shading
--------------------------------------------------------------------------------
target("ogre-hlms-pbs")
    set_kind("static")
    set_languages("c++17")
    add_deps("ogre-main", "ogre-hlms-common")

    -- Include directories
    add_includedirs("Components/Hlms/Pbs/include", {public = true})

    -- Source files
    add_files("Components/Hlms/Pbs/src/*.cpp")
    add_files("Components/Hlms/Pbs/src/Cubemaps/*.cpp")
    add_files("Components/Hlms/Pbs/src/InstantRadiosity/*.cpp")
    add_files("Components/Hlms/Pbs/src/IrradianceField/*.cpp")
    add_files("Components/Hlms/Pbs/src/LightProfiles/*.cpp")
    add_files("Components/Hlms/Pbs/src/Vct/*.cpp")

    -- Defines (OGRE_STATIC_LIB is in OgreBuildSettings.h)
    add_defines("OGRE_NONCLIENT_BUILD")

--------------------------------------------------------------------------------
-- ogre-hlms-unlit: Unlit materials
--------------------------------------------------------------------------------
target("ogre-hlms-unlit")
    set_kind("static")
    set_languages("c++17")
    add_deps("ogre-main", "ogre-hlms-common")

    -- Include directories
    add_includedirs("Components/Hlms/Unlit/include", {public = true})

    -- Source files
    add_files("Components/Hlms/Unlit/src/*.cpp")

    -- Defines (OGRE_STATIC_LIB is in OgreBuildSettings.h)
    add_defines("OGRE_NONCLIENT_BUILD")

--------------------------------------------------------------------------------
-- ogre-overlay: UI/text overlay
--------------------------------------------------------------------------------
target("ogre-overlay")
    set_kind("static")
    set_languages("c++17")
    add_deps("ogre-main", "ogre-hlms-unlit")

    -- Include directories
    add_includedirs("Components/Overlay/include", {public = true})

    -- Source files
    add_files("Components/Overlay/src/*.cpp")

    -- Dependencies
    add_packages("freetype", {public = true})

    -- Defines (OGRE_STATIC_LIB is in OgreBuildSettings.h)
    add_defines("OGRE_NONCLIENT_BUILD")
