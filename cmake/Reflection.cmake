include_guard(GLOBAL)
include(CheckCXXCompilerFlag)
include(Namespace)

set(PREVIOUS_REQUIRED_FLAGS "${CMAKE_REQUIRED_FLAGS}")
set(CMAKE_REQUIRED_FLAGS "-std=c++26")

check_cxx_compiler_flag(
    "-freflection"
    HAS_FREFLECTION
)

if(CMAKE_CXX_COMPILER_ID STREQUAL "Clang")
    check_cxx_compiler_flag(
        "-fexpansion-statements"
        HAS_EXPANSION_STATEMENTS
    )
else()
    set(HAS_EXPANSION_STATEMENTS TRUE)
endif()

set(CMAKE_REQUIRED_FLAGS "${_LEXI_PREVIOUS_REQUIRED_FLAGS}")
unset(PREVIOUS_REQUIRED_FLAGS)

if(HAS_FREFLECTION AND HAS_EXPANSION_STATEMENTS)
    set(LEXI_HAS_REFLECTION TRUE CACHE INTERNAL
        "Whether the compiler supports reflection"
        FORCE
    )
else()
    set(LEXI_HAS_REFLECTION FALSE CACHE INTERNAL
        "Whether the compiler supports reflection"
        FORCE
    )
endif()

if(NOT LEXI_HAS_REFLECTION)
    return()
endif()

set(LEXI_GNU_CLANG_REFLECTION_OPTIONS
    -freflection
)

add_library(reflection_options INTERFACE)
lexi_namespace_target(reflection_options)

if(CMAKE_CXX_COMPILER_ID STREQUAL "Clang")
    target_compile_options(reflection_options INTERFACE
        -freflection
        -fexpansion-statements
    )
else()
    target_compile_options(reflection_options INTERFACE
        -freflection
    )
endif()
