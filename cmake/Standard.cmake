include_guard(GLOBAL)

function(lexi_set_cpp_standard target standard)
    set_target_properties("${target}" PROPERTIES
        CXX_STANDARD "${standard}"
        CXX_STANDARD_REQUIRED ON
        CXX_EXTENSIONS OFF
    )
endfunction()
