import "bool.just"

docker       := env("LEXI_ENABLE_DOCKER")
docker_image := env("LEXI_DOCKER_IMAGE")

_ := (
    lexi_check_bool("docker", docker)
    + assert(docker_image != "", "docker_image must not be empty")
)
