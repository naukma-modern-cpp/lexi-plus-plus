include(Namespace)

set(LEXI_DEFAULT_OPTIONS_TARGET default_options)
set(LEXI_REFLECTION_OPTIONS_TARGET reflection_options)

add_library(${LEXI_DEFAULT_OPTIONS_TARGET} INTERFACE)
lexi_namespace_target(${LEXI_DEFAULT_OPTIONS_TARGET})

add_library(${LEXI_REFLECTION_OPTIONS_TARGET} INTERFACE)
lexi_namespace_target(${LEXI_REFLECTION_OPTIONS_TARGET})

target_compile_options(${LEXI_DEFAULT_OPTIONS_TARGET} INTERFACE
    $<$<CXX_COMPILER_ID:GNU,Clang>:
        -Wall
        -Wextra
        -Werror
        -Wpedantic
        -Wconversion
        -Wshadow
    >
    $<$<CXX_COMPILER_ID:MSVC>:
        /W4
        /WX
        /permissive-
    >
)

target_compile_options(${LEXI_REFLECTION_OPTIONS_TARGET} INTERFACE
    $<$<CXX_COMPILER_ID:GNU>:
        -freflection
    >
    $<$<CXX_COMPILER_ID:Clang>:
        -freflection-latest
    >
)
