import "constants.just"

[private]
[working-directory: LEXI_ROOT_DIR]
utilities_clean cli_executor:
    @{{cli_executor}} cmake -E rm -rf build
