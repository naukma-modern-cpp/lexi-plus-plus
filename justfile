import "just/settings.just"
import "just/constants.just"
import "just/cli_executor.just"
import "just/bool.just"
import "just/cmake.just"
import "just/utilities.just"

set dotenv-path := ".env"  # Load .env from the project directory.
set dotenv-filename := ""  # Disable searching parent directories.

docker       := env("LEXI_ENABLE_DOCKER", LEXI_FALSE)
docker_image := env("LEXI_DOCKER_IMAGE", LEXI_DEFAULT_DOCKER_IMAGE)

cli_executor := lexi_choose_cli_executor()

_ := lexi_check_bool("docker", docker)

default: build

[arg("target", help="CMake target to build")]
[arg("preset", long, pattern=LEXI_NON_EMPTY_PATTERN, help="CMake preset to use (e.g. debug)")]
[doc("Configure and build the project using a CMake preset.")]
build target=LEXI_NONE preset="release":                \
    (cmake_configure cli_executor preset)               \
    (cmake_build cli_executor target preset)

[arg("target", help="Executable target to run")]
[arg("preset", long, pattern=LEXI_NON_EMPTY_PATTERN, help="CMake preset to use (e.g. debug)")]
[doc("Build and run an executable target.")]
run target preset="release": (build ("__run_" + target) preset)

[doc("Remove generated build artifacts.")]
clean: (utilities_clean cli_executor)
