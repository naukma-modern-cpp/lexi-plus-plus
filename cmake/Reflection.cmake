include_guard(GLOBAL)
include(CheckCXXCompilerFlag)
include(Namespace)

set(LEXI_PREVIOUS_REQUIRED_FLAGS "${CMAKE_REQUIRED_FLAGS}")
set(CMAKE_REQUIRED_FLAGS "-std=c++26")

check_cxx_compiler_flag(
    "-freflection"
    LEXI_HAS_FREFLECTION
)

set(CMAKE_REQUIRED_FLAGS "${_LEXI_PREVIOUS_REQUIRED_FLAGS}")
unset(LEXI_PREVIOUS_REQUIRED_FLAGS)

if(NOT LEXI_HAS_FREFLECTION)
    return()
endif()

set(LEXI_GNU_CLANG_REFLECTION_OPTIONS
    -freflection
)

add_library(reflection_options INTERFACE)
lexi_namespace_target(reflection_options)

target_compile_options(reflection_options INTERFACE
    -freflection
)
