packer {
    required_plugins {
        linode = {
            version = ">=1.13.4"
            source  = "github.com/linode/linode"
        }
    }
}

source "linode" "image" {
    // Linode login
    linode_token = var.linode_token

    // Build instance
    region        = var.linode_region
    instance_type = var.linode_type
    state_timeout = var.state_timeout

    // SSH, with a temporary key generated for each build
    ssh_username = var.ssh_username
    ssh_timeout  = var.ssh_timeout

    // Image
    image_description    = "Packer generated image on ${timestamp()}"
    image_create_timeout = var.image_create_timeout
    cloud_init           = var.cloud_init
}
