import "constants.just"
import "argument_format.just"

[private]
[working-directory: LEXI_ROOT_DIR]
cmake_configure cli_executor preset:
    @{{cli_executor}} cmake --preset {{ quote(preset) }}

[private]
[working-directory: LEXI_ROOT_DIR]
cmake_build cli_executor target preset:
    @{{cli_executor}} cmake                                             \
        --build                                                         \
        --parallel {{ num_cpus() }}                                     \
        --preset {{ quote(preset) }}                                    \
        {{ lexi_format_optional_cmake_arg("--target", target) }}
