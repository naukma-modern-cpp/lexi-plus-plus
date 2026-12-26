LEXI_TRUE  := "true"
LEXI_FALSE := "false"

lexi_check_bool(name, value) := (
    if value == LEXI_TRUE {
        ""
    } else if value == LEXI_FALSE {
        ""
    } else {
        error(name + " must be '" + LEXI_TRUE + "' or '" + LEXI_FALSE + "', got: '" + value + "'")
    }
)
