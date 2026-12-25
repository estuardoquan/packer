servers = {
    "alpine" = {
        region = "us-east"
        type = "g6-nanode-1"
        template = "alpine"
        packages = [
            "docker",
            "docker-cli-compose",
        ]
        runcmd = [
            "rc-update add docker default",
            "rc-service docker start",
        ]
        users = {
            admin = {
                groups = ["docker", "wheel"]
            }
        }
    }
}

default_packages = [
    "build-base",
    "clang-extra-tools",
    "git",
    "lua-language-server",
    "neovim",
    "nodejs",
    "npm",
    "stow",
    "tmux",
    "tree-sitter-cli",
]
