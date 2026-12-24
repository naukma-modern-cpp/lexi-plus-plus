import "../constants.just"

set unstable

lexi_validate_arg_name(arg) := (
    if trim_start_match(arg, "--") == arg {
        error("Argument must start with '--': " + arg)
    } else {
        LEXI_VOID_STRING_RETURN
    }
)

lexi_format_optional_cmake_arg(arg, value) := lexi_validate_arg_name(arg) + (
    if value == LEXI_NONE {
        ""
    } else {
        arg + " " + quote(value)
    }
)
