include_guard(GLOBAL)

function(lexi_namespace_target target)
    if(NOT TARGET "${target}")
        message(FATAL_ERROR "Target '${target}' does not exist")
    endif()
    
    add_library("lexi::${target}" ALIAS "${target}")
endfunction()
