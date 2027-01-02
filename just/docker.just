LEXI_DOCKER_GCC             := "gcc"
LEXI_DOCKER_CLANG           := "clang"
LEXI_DOCKER_CLANG_BLOOMBERG := "clang-bloomberg"
LEXI_DOCKER_DISABLED        := "disabled"

lexi_invalid_docker_message(value) := (
    "docker must be "
    + "'" + LEXI_DOCKER_GCC + "', "
    + "'" + LEXI_DOCKER_CLANG + "', "
    + "'" + LEXI_DOCKER_CLANG_BLOOMBERG + "' or "
    + "'" + LEXI_DOCKER_DISABLED + "', "
    + "got: '" + value + "'"
)

lexi_validate_docker_option(value) := (
    if (
        value == LEXI_DOCKER_GCC             ||
        value == LEXI_DOCKER_CLANG           ||
        value == LEXI_DOCKER_CLANG_BLOOMBERG ||
        value == LEXI_DOCKER_DISABLED
    ) {
        ""
    } else {
        error(lexi_invalid_docker_message(value))
    }
)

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

lexi_choose_docker_image(variant, gcc_image, clang_image, clang_bloomberg_image) := (
    if variant == LEXI_DOCKER_GCC {
        gcc_image
    } else if variant == LEXI_DOCKER_CLANG {
        clang_image
    } else {
        clang_bloomberg_image
    }
)

lexi_docker_executor(variant, image) := (
    "docker run "
    + "--rm "
    + "--init "
    + "--interactive "
    + lexi_docker_user_arg()
    + "--env LEXI_BUILD_PREFIX=docker_" + variant + "_ "
    + "--volume .:/workspace "
    + "--workdir /workspace "
    + quote(image)
)
