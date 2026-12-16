include_guard(GLOBAL)
include(CheckCXXCompilerFlag)
include(Namespace)

check_cxx_compiler_flag(
    "-freflection"
    LEXI_HAS_FREFLECTION
)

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
