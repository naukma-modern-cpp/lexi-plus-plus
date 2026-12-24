include_guard(GLOBAL)

function(lexi_add_run_target_for target)
    if(NOT TARGET "${target}")
        message(FATAL_ERROR "Target '${target}' does not exist.")
    endif()

    get_target_property(target_type "${target}" TYPE)

    if(NOT target_type STREQUAL "EXECUTABLE")
        message(FATAL_ERROR "Target '${target}' is not an executable.")
    endif()

    add_custom_target("__run_${target}"
        COMMAND "$<TARGET_FILE:${target}>"
        DEPENDS "${target}"
        USES_TERMINAL
        VERBATIM
    )
endfunction()
