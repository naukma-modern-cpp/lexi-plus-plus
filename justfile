import "just/constants.just"

mod lexi "just"

default: build

[arg("target", help="CMake target to build")]
[arg("preset", long, pattern=LEXI_NON_EMPTY_PATTERN, help="CMake preset to use (e.g. debug)")]
[doc("Configure and build the project using a CMake preset.")]
build target=LEXI_NONE preset="release":
    @just lexi::cmake::native::configure --preset {{ quote(preset) }}
    @just lexi::cmake::native::build --preset {{ quote(preset) }} --target {{ quote(target) }}

[doc("Remove generated build artifacts.")]
clean:
    @just lexi::utilities::clean
