function(lexi_set_cpp_standard target standard)
    set_target_properties(${target} PROPERTIES
        CXX_STANDARD ${standard}
        CXX_STANDARD_REQUIRED OFF
        CXX_EXTENSIONS OFF
    )
endfunction()
