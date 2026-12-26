include(DefaultOptions)
include(Reflection)
include(Standard)

add_executable(lexi_virtual_collection 1_virtual_collection.cpp)
lexi_set_cpp_standard(lexi_virtual_collection 23)
target_link_libraries(lexi_virtual_collection PRIVATE lexi::default_options)

add_executable(lexi_tuple_lambdas 2_tuple_lambdas.cpp)
lexi_set_cpp_standard(lexi_tuple_lambdas 20)
target_link_libraries(lexi_tuple_lambdas PRIVATE lexi::default_options)

add_executable(lexi_variant_lambdas 3_variant_lambdas.cpp)
lexi_set_cpp_standard(lexi_variant_lambdas 20)
target_link_libraries(lexi_variant_lambdas PRIVATE lexi::default_options)

add_executable(lexi_di_reports 4_di_reports.cpp)
lexi_set_cpp_standard(lexi_di_reports 20)
target_link_libraries(lexi_di_reports PRIVATE lexi::default_options)

if(LEXI_HAS_REFLECTION)
    add_executable(lexi_reflection_reports 5_reflection_reports.cpp)
    lexi_set_cpp_standard(lexi_reflection_reports 26)
    target_link_libraries(lexi_reflection_reports 
        PRIVATE 
            lexi::default_options_no_wshadow 
            lexi::reflection_options
    )
    set_target_properties(lexi_reflection_reports PROPERTIES CXX_CLANG_TIDY "")
endif()
