set unstable

LEXI_DEFAULT_EXECUTOR := ""

LEXI_DOCKER_EXECUTOR := (
    "MSYS_NO_PATHCONV=1 docker run "
    + "--rm "
    + "--interactive "
    + "--volume " + quote("a:/workspace")
    + " --workdir /workspace "
    + quote(docker_image)
)

lexi_choose_cli_executor() := (
    if docker == "true" {
        LEXI_DOCKER_EXECUTOR
    } else {
        LEXI_DEFAULT_EXECUTOR
    }
)
