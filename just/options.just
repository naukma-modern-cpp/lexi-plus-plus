import "bool.just"
import "constants.just"

docker       := env("LEXI_ENABLE_DOCKER", LEXI_FALSE)
docker_image := env("LEXI_DOCKER_IMAGE", LEXI_DEFAULT_DOCKER_IMAGE)

_ := lexi_check_bool("docker", docker)
