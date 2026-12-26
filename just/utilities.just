import "constants.just"

[working-directory: LEXI_ROOT_DIR]
clean:
    @cmake -E rm -rf build
