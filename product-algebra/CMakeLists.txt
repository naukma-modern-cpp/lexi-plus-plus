cmake_minimum_required(VERSION 3.20)
project(product_algebra CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
if (MSVC)
    add_compile_options(/W4 /utf-8 /permissive-)
else()
    add_compile_options(-Wall -Wextra -pedantic)
endif()

# бібліотека лише із заголовків
add_library(algebra INTERFACE)
target_include_directories(algebra INTERFACE ${CMAKE_CURRENT_SOURCE_DIR}/include)

# кожен .cpp у examples/ — окрема програма; новий файл підхоплюється сам
file(GLOB EXAMPLES CONFIGURE_DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/examples/*.cpp)
foreach(src ${EXAMPLES})
    get_filename_component(name ${src} NAME_WE)
    add_executable(${name} ${src})
    target_link_libraries(${name} PRIVATE algebra)
endforeach()

# кожен .cpp у tests/ — окремий тест для ctest
enable_testing()
file(GLOB TESTS CONFIGURE_DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/tests/*.cpp)
foreach(src ${TESTS})
    get_filename_component(name ${src} NAME_WE)
    add_executable(test_${name} ${src})
    target_link_libraries(test_${name} PRIVATE algebra)
    add_test(NAME ${name} COMMAND test_${name})
endforeach()
