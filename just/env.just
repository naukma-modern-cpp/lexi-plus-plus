lexi_error_on_env_var_missing(env_var_name) := (
    error(
        "Required environment variable '" + env_var_name + "' is not set. "
        + "Please create a .env file by copying .env.template and make sure the variable is defined there, "
        + "or set it directly in your environment before running this command."
    )
)

lexi_env_var(env_var_name) := (
    if env(env_var_name, "") == "" {
        lexi_error_on_env_var_missing(env_var_name)
    } else {
        env(env_var_name, "")
    }
)

lexi_read_from_parent_ctx_or_env(var_name, env_var_name) := (
    if env(var_name, "") == "" {
        lexi_env_var(env_var_name)
    } else {
        env(var_name)
    }
)
