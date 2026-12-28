set unstable 

import "constants.just"
import "argument_format.just"

[private]
[working-directory: LEXI_ROOT_DIR]
cmake_configure preset:
    @cmake --preset {{ quote(preset) }}

[private]
[working-directory: LEXI_ROOT_DIR]
cmake_build target preset:
    @cmake                                                              \
        --build                                                         \
        --parallel {{ num_cpus() }}                                     \
        --preset {{ quote(preset) }}                                    \
        {{ lexi_format_optional_cmake_arg("--target", target) }}
