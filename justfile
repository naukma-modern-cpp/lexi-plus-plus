import "just/settings.just"
import "just/constants.just"
import "just/cli_executor.just"
import "just/env.just"
import "just/cmake.just"
import "just/utilities.just"

set export
set dotenv-load

docker          := lexi_read_from_parent_ctx_or_env("docker", "ENABLE_DOCKER")
docker_image    := lexi_read_from_parent_ctx_or_env("docker_image", "DOCKER_IMAGE")

cli_executor    := lexi_choose_cli_executor()

default: build

[arg("target", help="CMake target to build")]
[arg("preset", long, pattern=LEXI_NON_EMPTY_PATTERN, help="CMake preset to use (e.g. debug)")]
[doc("Configure and build the project using a CMake preset.")]
build target=LEXI_NONE preset="release":    \
    (cmake_configure preset)                \
    (cmake_build target preset)

[arg("target", help="Executable target to run")]
[arg("preset", long, pattern=LEXI_NON_EMPTY_PATTERN, help="CMake preset to use (e.g. debug)")]
[doc("Build and run an executable target.")]
run target preset="release": (build ("__run_" + target) preset)

[doc("Remove generated build artifacts.")]
clean: utilities_clean
