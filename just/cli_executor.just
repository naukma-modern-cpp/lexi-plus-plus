import "options.just"
import "docker.just"
import "constants.just"

LEXI_DEFAULT_EXECUTOR := ""

lexi_choose_cli_executor() := (
    if docker == LEXI_DOCKER_DISABLED {
        LEXI_DEFAULT_EXECUTOR
    } else {
        lexi_docker_executor(
            docker,
            lexi_choose_docker_image(
                docker,
                docker_gcc_image,
                docker_clang_image,
                docker_clang_bloomberg_image
            )
        )
    }
)
