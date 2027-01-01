import "constants.just"

[private]
[working-directory: LEXI_ROOT_DIR]
utilities_clean:
    @cmake -E rm -rf build
