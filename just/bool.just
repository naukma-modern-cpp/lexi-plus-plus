LEXI_TRUE  := "true"
LEXI_FALSE := "false"

lexi_bool(value) := (
    if value == LEXI_TRUE {
        value
    } else if value == LEXI_FALSE {
        value
    } else {
        error("Expected '" + LEXI_TRUE + "' or '" + LEXI_FALSE + "', got: '" + value + "'")
    }
)
