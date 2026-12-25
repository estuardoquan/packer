build {
    source "linode.image" {
        name           = "alpine"
        image          = var.source_image["alpine"]
        image_label    = var.image_label["alpine"]
        instance_label = "packer-${var.image_label["alpine"]}"
    }

    provisioner "shell" {
        scripts = concat(var.user_scripts, [
          "${path.root}/configs/custom.sh",
          "${path.root}/configs/cleanup.sh",
        ])
    }
}
