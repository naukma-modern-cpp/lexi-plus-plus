include_guard(GLOBAL)

set(LEXI_NAMESPACE lexi)

function(lexi_namespace_target target)
    if(NOT TARGET "${target}")
        message(FATAL_ERROR "Target '${target}' does not exist")
    endif()
    
    add_library("${LEXI_NAMESPACE}::${target}" ALIAS "${target}")
endfunction()
