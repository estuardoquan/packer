data "linode_images" "template" {
  for_each = toset([for server in var.servers : server.template])

  latest = true

  filter {
    name   = "label"
    values = [each.key]
  }

  filter {
    name   = "is_public"
    values = ["false"]
  }
}

resource "linode_instance" "default" {
  for_each = var.servers

  label  = each.key
  region = each.value.region
  type   = each.value.type
  tags   = each.value.tags

  image     = data.linode_images.template[each.value.template].images[0].id
  swap_size = each.value.swap_size

  # root login; the API requires a key or a password with an image
  authorized_keys = [local.ssh_public_key]

  private_ip  = each.value.net.private_ip
  firewall_id = each.value.net.firewall_id

  metadata {
    user_data = base64encode(local.user_data[each.key])
  }

  lifecycle {
    # each of these replaces the instance when it changes
    ignore_changes = [
      image,
      authorized_keys,
      metadata,
    ]
  }
}
