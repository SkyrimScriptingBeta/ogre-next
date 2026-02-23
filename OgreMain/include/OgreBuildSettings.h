// OgreBuildSettings.h - xmake static build configuration for D3D11
// This file replaces CMake-generated OgreBuildSettings.h

#ifndef __Custom_Config_H_
#define __Custom_Config_H_

// Static library build
#define OGRE_STATIC_LIB

// Debug levels (0 = disabled, 1 = enabled)
#ifdef NDEBUG
#    define OGRE_DEBUG_LEVEL_DEBUG 0
#    define OGRE_DEBUG_LEVEL_RELEASE 0
#else
#    define OGRE_DEBUG_LEVEL_DEBUG 1
#    define OGRE_DEBUG_LEVEL_RELEASE 0
#endif

// Render systems - D3D11 only
#define OGRE_BUILD_RENDERSYSTEM_D3D11

// Components
#define OGRE_BUILD_COMPONENT_HLMS_PBS
#define OGRE_BUILD_COMPONENT_HLMS_UNLIT
#define OGRE_BUILD_COMPONENT_OVERLAY

// Endianness - x64 Windows is little endian
#define OGRE_CONFIG_LITTLE_ENDIAN

// Precision - single precision floats
#define OGRE_DOUBLE_PRECISION 0

// Node transform inheritance
#define OGRE_NODE_INHERIT_TRANSFORM 0

// Memory allocator (0 = none, 1 = standard, 3 = user-provided, 5 = track)
// Using 0 to avoid protected inheritance issues with operator delete
#define OGRE_MEMORY_ALLOCATOR 0

// Custom allocator usage
#define OGRE_CONTAINERS_USE_CUSTOM_MEMORY_ALLOCATOR 0
#define OGRE_STRING_USE_CUSTOM_MEMORY_ALLOCATOR 0

// Memory tracker (0 = off)
#define OGRE_MEMORY_TRACKER_DEBUG_MODE 0
#define OGRE_MEMORY_TRACKER_RELEASE_MODE 0

// Assert mode (0 = standard, 1 = exceptions)
#define OGRE_ASSERT_MODE 1

// Threading - use std::thread (provider 4)
#define OGRE_THREAD_SUPPORT 1
#define OGRE_THREAD_PROVIDER 4

// MeshLod generation
#define OGRE_NO_MESHLOD 0

// Image codecs - FreeImage enabled
#define OGRE_NO_FREEIMAGE 0

// JSON support - enabled (for HLMS materials)
#define OGRE_NO_JSON 0

// DDS codec - enabled
#define OGRE_NO_DDS_CODEC 0

// Disabled codecs
#define OGRE_NO_PVRTC_CODEC 1
#define OGRE_NO_ETC_CODEC 1
#define OGRE_NO_STBI_CODEC 1
#define OGRE_NO_ASTC_CODEC 1

// ZIP archive support - enabled
#define OGRE_NO_ZIP_ARCHIVE 0

// Viewport orientation mode
#define OGRE_NO_VIEWPORT_ORIENTATIONMODE 0

// OpenGL ES features (not used with D3D11)
#define OGRE_NO_GLES2_GLSL_OPTIMISER 1
#define OGRE_NO_GLES2_VAO_SUPPORT 1
#define OGRE_NO_GL_STATE_CACHE_SUPPORT 1
#define OGRE_NO_GLES3_SUPPORT 1

// RenderDoc integration
#define OGRE_NO_RENDERDOC_INTEGRATION 1

// TBB scheduler (we use std::thread, not TBB)
#define OGRE_NO_TBB_SCHEDULER 1

// Profiling
#define OGRE_PROFILING 0
#define OGRE_PROFILING_EXHAUSTIVE 0

// Quad buffer stereo
#define OGRE_NO_QUAD_BUFFER_STEREO 1

// AMD AGS extension
#define OGRE_NO_AMD_AGS 1

// Fine light mask granularity
#define OGRE_NO_FINE_LIGHT_MASK_GRANULARITY 0

// Light OBB restraint
#define OGRE_ENABLE_LIGHT_OBB_RESTRAINT 0

// SIMD - enabled for x64
#define OGRE_USE_SIMD 1

// Restrict aliasing
#define OGRE_RESTRICT_ALIASING 1

// IdString always readable (debug feature)
#ifdef NDEBUG
#    define OGRE_IDSTRING_ALWAYS_READABLE 0
#else
#    define OGRE_IDSTRING_ALWAYS_READABLE 1
#endif

#endif // __Custom_Config_H_
