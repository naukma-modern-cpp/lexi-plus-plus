set unstable

import "../constants.just"
import "argument_format.just"

[working-directory: LEXI_ROOT_DIR]
[arg("preset", long)]
configure preset:
    @cmake --preset {{ quote(preset) }}

[working-directory: LEXI_ROOT_DIR]
[arg("preset", long)]
[arg("target", long)]
build target preset:
    @cmake                                                              \
        --build                                                         \
        --parallel                                                      \
        --preset {{ quote(preset) }}                                    \
        {{ lexi_format_optional_cmake_arg("--target", target) }}
