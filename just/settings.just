set minimum-version := '1.56.0'

set unstable
set lists

[windows]
set shell := ["powershell.exe", "-NoLogo", "-NoProfile", "-Command"]

set dotenv-path := ".env"  # Load .env from the project directory.
set dotenv-filename := ""  # Disable searching parent directories.
set dotenv-required
