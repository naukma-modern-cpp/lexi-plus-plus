import "just/constants.just"

mod lexi "just"

default: build

[doc("Configure and build the project using a CMake preset.")]
[arg("preset", long, pattern=LEXI_NON_EMPTY_PATTERN, help="CMake preset to use (e.g. debug)")]
[arg("target", help="CMake target to build")]
build target=LEXI_NONE preset="release":
    @just lexi::cmake::native::configure --preset {{preset}}
    @just lexi::cmake::native::build --preset "{{preset}}" --target "{{target}}"

[doc("Remove generated build artifacts.")]
clean:
    @just lexi::utilities::clean
