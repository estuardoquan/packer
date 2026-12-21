pve_node     = "pve-38"

cloud_init_storage_pool = "proxmox"
disk_storage_pool       = "proxmox"
efi_storage_pool        = "proxmox"
iso_storage_pool        = "proxmox"

disk_size = "12G"
memory    = 4096
swap_size = 2048
vcpu      = 4

net_bridge = "vmbr0"

ssh_keypair_name     = "id_ed25519"
ssh_private_key_file = "~/.ssh/id_ed25519"
ssh_public_key_file  = "~/.ssh/id_ed25519.pub"

vm_id = {
  "fedora" = 310
}

vm_template = {
  "fedora" = "fedora-gnome"
}
