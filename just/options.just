import "docker.just"
import "argument_format.just"

docker                       := env("LEXI_DEFAULT_DOCKER")
docker_gcc_image             := env("LEXI_DOCKER_GCC_IMAGE")
docker_clang_image           := env("LEXI_DOCKER_CLANG_IMAGE")
docker_clang_bloomberg_image := env("LEXI_DOCKER_CLANG_BLOOMBERG_IMAGE")

_ := (
    lexi_validate_docker_option(docker)
    + lexi_validate_not_empty("docker_gcc_image", docker_gcc_image)
    + lexi_validate_not_empty("docker_clang_image", docker_clang_image)
    + lexi_validate_not_empty("docker_clang_bloomberg_image", docker_clang_bloomberg_image)
)
