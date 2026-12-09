include(DefaultOptions)

add_executable(lexi_virtual 1_virtual.cpp)
target_link_libraries(lexi_virtual lexi::default_options)

add_executable(lexi_static 2_static.cpp)
target_link_libraries(lexi_static lexi::default_options)

add_executable(lexi_variant 3_variant.cpp)
target_link_libraries(lexi_variant lexi::default_options)

add_executable(lexi_erasure_di 4_erasure_di.cpp)
target_link_libraries(lexi_erasure_di lexi::default_options)

add_executable(lexi_reflection 5_reflection.cpp)
target_link_libraries(lexi_reflection default_options reflection_options)
target_compile_features(lexi_reflection PRIVATE cxx_std_26)