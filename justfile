import "just/settings.just"
import "just/constants.just"
import "just/cmake.just"
import "just/utilities.just"

default: build

[arg("target", help="CMake target to build")]
[arg("preset", long, pattern=LEXI_NON_EMPTY_PATTERN, help="CMake preset to use (e.g. debug)")]
[doc("Configure and build the project using a CMake preset.")]
build target=LEXI_NONE preset="release":    \
    (cmake_configure preset)                \
    (cmake_build target preset)

[doc("Remove generated build artifacts.")]
clean: utilities_clean
