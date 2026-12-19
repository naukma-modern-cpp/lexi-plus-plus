cmake_minimum_required(VERSION 3.25)
project(lexi-plus-plus LANGUAGES CXX)

list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/cmake")

include(ClangTidy)

add_subdirectory(collections)
add_subdirectory(lexi)
add_subdirectory(product-algebra)
