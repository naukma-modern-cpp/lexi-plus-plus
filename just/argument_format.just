import "constants.just"

lexi_validate_arg_name(arg) := (
    if trim_start_match(arg, "--") == arg {
        error("Argument must start with '--': " + arg)
    } else {
        LEXI_VOID_STRING_RETURN
    }
)

lexi_validate_not_empty(name, value) := (
    if value == "" {
        error(name + " must not be empty")
    } else {
        ""
    }
)

lexi_format_optional_cmake_arg(arg, value) := lexi_validate_arg_name(arg) + (
    if value == LEXI_NONE {
        ""
    } else {
        arg + " " + quote(value)
    }
)
