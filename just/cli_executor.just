LEXI_DEFAULT_EXECUTOR := ""

LEXI_DOCKER_EXECUTOR := (
    "MSYS_NO_PATHCONV=1 docker run "
    + "--rm "
    + "--interactive "
    + "--env LEXI_BUILD_PREFIX=docker_ "
    + "--volume " + quote(LEXI_ROOT_DIR + ":/workspace")
    + " --workdir /workspace "
    + quote(docker_image)
)

lexi_choose_cli_executor() := (
    if docker == LEXI_TRUE {
        LEXI_DOCKER_EXECUTOR
    } else {
        LEXI_DEFAULT_EXECUTOR
    }
)
