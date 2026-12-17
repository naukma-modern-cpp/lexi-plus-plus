include_guard(GLOBAL)
include(Namespace)

set(LEXI_GNU_CLANG_COMMON_OPTIONS
    -Wall
    -Wextra
    -Werror
    -Wpedantic
    -Wconversion
)

set(LEXI_GNU_CLANG_DEFAULT_OPTIONS
    ${LEXI_GNU_CLANG_COMMON_OPTIONS}
    -Wshadow
)

set(LEXI_MSVC_DEFAULT_OPTIONS
    /W4
    /WX
    /permissive-
    /utf-8
)

add_library(default_options INTERFACE)
lexi_namespace_target(default_options)

add_library(default_options_no_wshadow INTERFACE)
lexi_namespace_target(default_options_no_wshadow)

target_compile_options(default_options INTERFACE
    "$<$<CXX_COMPILER_ID:GNU,Clang,AppleClang>:${LEXI_GNU_CLANG_DEFAULT_OPTIONS}>"
    "$<$<CXX_COMPILER_ID:MSVC>:${LEXI_MSVC_DEFAULT_OPTIONS}>"
)

target_compile_options(default_options_no_wshadow INTERFACE
    "$<$<CXX_COMPILER_ID:GNU,Clang,AppleClang>:${LEXI_GNU_CLANG_COMMON_OPTIONS}>"
    "$<$<CXX_COMPILER_ID:MSVC>:${LEXI_MSVC_DEFAULT_OPTIONS}>"
)
