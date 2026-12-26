set unstable

import "just/constants.just"
import "just/cli_executor.just"
import "just/bool.just"

mod lexi "just"

set export
set dotenv-load

docker       := env("docker", env("ENABLE_DOCKER", LEXI_FALSE))
docker_image := env("docker_image", env("DOCKER_IMAGE", LEXI_DEFAULT_DOCKER_IMAGE))

cli_executor := lexi_choose_cli_executor()

_ := lexi_check_bool("docker", docker)

default: build

[arg("target", help="CMake target to build")]
[arg("preset", long, pattern=LEXI_NON_EMPTY_PATTERN, help="CMake preset to use (e.g. debug)")]
[doc("Configure and build the project using a CMake preset.")]
build target=LEXI_NONE preset="release":
    @{{cli_executor}} just lexi::cmake::native::configure --preset {{ quote(preset) }}
    @{{cli_executor}} just lexi::cmake::native::build --preset {{ quote(preset) }} --target {{ quote(target) }}

[arg("target", help="Executable target to run")]
[arg("preset", long, pattern=LEXI_NON_EMPTY_PATTERN, help="CMake preset to use (e.g. debug)")]
[doc("Build and run an executable target.")]
run target preset="release":
    @just build {{ quote("__run_" + target) }} --preset {{ quote(preset) }}

[doc("Remove generated build artifacts.")]
clean:
    @{{cli_executor}} just lexi::utilities::clean
