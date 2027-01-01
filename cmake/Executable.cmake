include_guard(GLOBAL)

function(lexi_add_run_target_for target)
    if(NOT TARGET "${target}")
        message(FATAL_ERROR "Target '${target}' does not exist.")
    endif()

    get_target_property(target_type "${target}" TYPE)

    if(NOT target_type STREQUAL "EXECUTABLE")
        message(FATAL_ERROR "Target '${target}' is not an executable.")
    endif()

    set(run_target "__run_${target}")

    add_custom_target("${run_target}"
        COMMAND "${target}"
        WORKING_DIRECTORY "${PROJECT_SOURCE_DIR}"
        USES_TERMINAL
        VERBATIM
    )

    add_dependencies("${run_target}" "${target}")
endfunction()
