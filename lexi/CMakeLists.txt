include(DefaultOptions)
include(Standard)

add_executable(lexi_virtual 1_virtual.cpp)
target_link_libraries(lexi_virtual PRIVATE lexi::default_options)
lexi_set_cpp_standard(lexi_virtual 17)

add_executable(lexi_static 2_static.cpp)
target_link_libraries(lexi_static PRIVATE lexi::default_options)
lexi_set_cpp_standard(lexi_static 23)

add_executable(lexi_variant 3_variant.cpp)
target_link_libraries(lexi_variant PRIVATE lexi::default_options)
lexi_set_cpp_standard(lexi_variant 23)

add_executable(lexi_erasure_di 4_erasure_di.cpp)
target_link_libraries(lexi_erasure_di PRIVATE lexi::default_options)
lexi_set_cpp_standard(lexi_erasure_di 20)

add_executable(lexi_reflection 5_reflection.cpp)
target_link_libraries(lexi_reflection 
    PRIVATE 
        lexi::default_options_no_wshadow 
        lexi::reflection_options
)
lexi_set_cpp_standard(lexi_reflection 26)
