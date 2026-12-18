mod cmake       "just/cmake"
mod utilities   "just/utilities.just"

default: build

build preset="release":
    @just cmake::native::configure {{preset}}
    @just cmake::native::build {{preset}}

clean:
    @just utilities::clean
