import "../paths.just"

[working-directory: LEXI_ROOT_DIR]
configure preset:
    @cmake --preset {{preset}}

[working-directory: LEXI_ROOT_DIR]
build preset:
    @cmake --build --preset {{preset}} --parallel
