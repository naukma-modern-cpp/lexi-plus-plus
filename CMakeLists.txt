cmake_minimum_required(VERSION 3.30)
project(MyProject VERSION 1.0.0 LANGUAGES CXX)

list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/cmake")

# add_subdirectory(collections)
add_subdirectory(lexi)
