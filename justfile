import "just/constants.just"

mod lexi "just"

default: build

[arg("target", help="CMake target to build")]
[arg("preset", long, pattern=LEXI_NON_EMPTY_PATTERN, help="CMake preset to use (e.g. debug)")]
[doc("Configure and build the project using a CMake preset.")]
build target=LEXI_NONE preset="release":        \
    (lexi::cmake::native::configure preset)     \
    (lexi::cmake::native::build target preset)

[doc("Remove generated build artifacts.")]
clean: lexi::utilities::clean
