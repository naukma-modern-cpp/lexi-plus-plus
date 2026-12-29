import "options.just"
import "constants.just"
import "bool.just"

LEXI_DEFAULT_EXECUTOR := ""

LEXI_DOCKER_IS_ROOTLESS_CHECK_SHELL := (
    "docker info --format '{{.SecurityOptions}}' 2>/dev/null || echo unavailable"
)

lexi_docker_user_arg() := (
    if (
        os() == "linux" && 
        shell(LEXI_DOCKER_IS_ROOTLESS_CHECK_SHELL) !~ "rootless|unavailable"
    ) {
        "--user " + shell("id -u") + ":" + shell("id -g") + " "
    } else {
        ""
    }
)

lexi_docker_executor() := (
    "MSYS_NO_PATHCONV=1 docker run "
    + "--rm "
    + "--interactive "
    + lexi_docker_user_arg()
    + "--env LEXI_BUILD_PREFIX=docker_ "
    + "--volume " + quote(LEXI_ROOT_DIR + ":/workspace") + " "
    + "--workdir /workspace "
    + quote(docker_image)
)

lexi_choose_cli_executor() := (
    if docker == LEXI_TRUE {
        lexi_docker_executor()
    } else {
        LEXI_DEFAULT_EXECUTOR
    }
)
