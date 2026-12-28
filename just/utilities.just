import "constants.just"

[private]
[working-directory: LEXI_ROOT_DIR]
clean:
    @cmake -E rm -rf build
