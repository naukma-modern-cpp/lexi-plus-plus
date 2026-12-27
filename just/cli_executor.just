LEXI_DOCKER_USER := if docker != LEXI_TRUE {
    ""
} else if os() != "linux" {
    ""
} else if shell("docker info --format '{{.SecurityOptions}}'") =~ "rootless" {
    ""
} else {
    "--user " + shell("id -u") + ":" + shell("id -g") + " "
}

LEXI_DEFAULT_EXECUTOR := ""

LEXI_DOCKER_EXECUTOR := (
    "MSYS_NO_PATHCONV=1 docker run "
    + "--rm "
    + "--interactive "
    + LEXI_DOCKER_USER
    + "--env LEXI_BUILD_PREFIX=docker_ "
    + "--volume " + quote(LEXI_ROOT_DIR + ":/workspace") + " "
    + "--workdir /workspace "
    + quote(docker_image)
)

lexi_choose_cli_executor() := (
    if docker == LEXI_TRUE {
        LEXI_DOCKER_EXECUTOR
    } else {
        LEXI_DEFAULT_EXECUTOR
    }
)
