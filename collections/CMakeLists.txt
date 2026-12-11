include(DefaultOptions)
include(Standard)

add_executable(lexi_virtual_collection 1_virtual_collection.cpp)
target_link_libraries(lexi_virtual_collection PRIVATE lexi::default_options)
lexi_set_cpp_standard(lexi_virtual_collection 23)

add_executable(lexi_tuple_lambdas 2_tuple_lambdas.cpp)
target_link_libraries(lexi_tuple_lambdas PRIVATE lexi::default_options)
lexi_set_cpp_standard(lexi_tuple_lambdas 23)

add_executable(lexi_variant_lambdas 3_variant_lambdas.cpp)
target_link_libraries(lexi_variant_lambdas PRIVATE lexi::default_options)
lexi_set_cpp_standard(lexi_variant_lambdas 23)

add_executable(lexi_di_reports 4_di_reports.cpp)
target_link_libraries(lexi_di_reports PRIVATE lexi::default_options)
lexi_set_cpp_standard(lexi_di_reports 20)

add_executable(lexi_reflection_reports 5_reflection_reports.cpp)
target_link_libraries(lexi_reflection_reports 
    PRIVATE 
        lexi::default_options_no_wshadow 
        lexi::reflection_options
)
lexi_set_cpp_standard(lexi_reflection_reports 26)
