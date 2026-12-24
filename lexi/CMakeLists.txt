include(DefaultOptions)
include(Standard)
include(Executable)

add_executable(lexi_virtual 1_virtual.cpp)
lexi_set_cpp_standard(lexi_virtual 20)
target_link_libraries(lexi_virtual PRIVATE lexi::default_options)
lexi_add_run_target_for(lexi_virtual)

add_executable(lexi_static 2_static.cpp)
lexi_set_cpp_standard(lexi_static 23)
target_link_libraries(lexi_static PRIVATE lexi::default_options)
lexi_add_run_target_for(lexi_static)

add_executable(lexi_variant 3_variant.cpp)
lexi_set_cpp_standard(lexi_variant 23)
target_link_libraries(lexi_variant PRIVATE lexi::default_options)
lexi_add_run_target_for(lexi_variant)

add_executable(lexi_erasure_di 4_erasure_di.cpp)
lexi_set_cpp_standard(lexi_erasure_di 20)
target_link_libraries(lexi_erasure_di PRIVATE lexi::default_options)
lexi_add_run_target_for(lexi_erasure_di)

if(LEXI_HAS_FREFLECTION)
    add_executable(lexi_reflection 5_reflection.cpp)
    lexi_set_cpp_standard(lexi_reflection 26)
    target_link_libraries(lexi_reflection 
        PRIVATE 
            lexi::default_options_no_wshadow 
            lexi::reflection_options
    )
    lexi_add_run_target_for(lexi_reflection)
endif()
