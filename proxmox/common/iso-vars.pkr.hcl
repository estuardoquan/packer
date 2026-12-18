// ISO Variables //
variable "iso_download_pve" {
  description = "Download the ISO directly on the Proxmox node."
  type        = bool
  default     = true
}

variable "iso_storage_pool" {
  type    = string
  default = "local"
}

variable "apt_proxy_http" {
  description = <<EOT
  APT proxy URL for Ubuntu, format: 'http://[[user][:pass]@]host[:port]/'. Default 'null' skips setting proxy.
  EOT
  type        = string
  default     = ""
}

variable "apt_proxy_https" {
  description = <<EOT
  APT proxy URL for Ubuntu, format: 'https://[[user][:pass]@]host[:port]/'. Default 'null' skips setting proxy.
  EOT
  type        = string
  default     = ""
}

variable "iso_url" {
  type = map(string)
  default = {
    "alpine3"  = "https://dl-cdn.alpinelinux.org/alpine/v3.24/releases/x86_64/alpine-virt-3.24.1-x86_64.iso"
    "debian13" = "https://cdimage.debian.org/cdimage/archive/13.7.0/amd64/iso-cd/debian-13.7.0-amd64-netinst.iso"
    "fedora45" = "https://download.fedoraproject.org/pub/fedora/linux/releases/45/Server/x86_64/iso/Fedora-Server-netinst-x86_64-45-1.4.iso"
  }
}

variable "iso_checksum" {
  type = map(string)
  default = {
    "alpine3"  = "file:https://dl-cdn.alpinelinux.org/alpine/v3.24/releases/x86_64/alpine-virt-3.24.1-x86_64.iso.sha256"
    "debian13" = "file:https://cdimage.debian.org/cdimage/archive/13.7.0/amd64/iso-cd/SHA256SUMS"
    "fedora45" = "file:https://dl.fedoraproject.org/pub/fedora/linux/releases/45/Server/x86_64/iso/Fedora-Server-45-1.4-x86_64-CHECKSUM"
  }
}

variable "unmount_iso" {
  type    = bool
  default = true
}

variable "os" {
  description = "OS Type, defaults to Linux 6.x-2.6 Kernel"
  type        = string
  default     = "l26"
}

variable "vm_id" {
  type = map(number)
  default = {
    "alpine3"  = 200
    "debian13" = 400
    "fedora45" = 300
  }
}

variable "vm_template" {
  type = map(string)
  default = {
    "alpine3"  = ""
    "debian13" = ""
    "fedora45" = ""
  }
}

// Boot Commands //
variable "boot_wait" {
  type    = string
  default = "5s"
}

variable "boot_cmd_alpine" {
  description = "Boot command for Alpine — types into the live shell"
  type        = list(string)
  default = [
    "<wait30>root<enter><wait5>",
    "setup-interfaces -a -r<enter><wait10>",
    "wget -O /tmp/answers http://{{ .HTTPIP }}:{{ .HTTPPort }}/answers<enter><wait5>",
    "ERASE_DISKS=/dev/sda setup-alpine -e -f /tmp/answers<enter><wait30>",
    "mount /dev/vg0/lv_root /mnt<enter><wait5>",
    "apk add -U --root /mnt qemu-guest-agent qemu-guest-agent-openrc<enter><wait1m>",
    "chroot /mnt rc-update add qemu-guest-agent default<enter><wait5>",
    "umount /mnt<enter><wait5>",
    "reboot<enter>"
  ]
}

variable "boot_cmd_debian" {
  description = "Boot command for Debian"
  type        = list(string)
  default = [
    "<tab>",
    "<bs><bs><bs><bs><bs><bs><bs><bs><bs><bs>",
    "auto=true ",
    "priority=critical ",
    "preseed/url=http://{{ .HTTPIP }}:{{ .HTTPPort }}/preseed.cfg ",
    "<wait><enter>"
  ]
}

variable "boot_cmd_debian_efi" {
  description = "Boot command for Debian"
  type        = list(string)
  default = [
    "<wait5>c<wait>",
    "linux /install.amd/vmlinuz auto=true priority=critical preseed/url=http://{{ .HTTPIP }}:{{ .HTTPPort }}/preseed.cfg ---<enter><wait>",
    "initrd /install.amd/initrd.gz<enter><wait>",
    "boot<enter>"
  ]
}

variable "boot_cmd_fedora" {
  description = "Boot command for Fedora"
  type        = list(string)
  default = [
    "<up>",
    "e",
    "<down><down><down><left>",
    " hostname=fedora",
    " inst.ks=http://{{.HTTPIP}}:{{.HTTPPort}}/anaconda-ks.cfg <wait><f10>"
  ]
}

variable "user_scripts" {
  description = "Additional local script paths to upload and run after the built-in scripts. These are appended to the default scripts and will not replace them."
  type        = list(string)
  default     = []
}

variable "task_timeout" {
  description = "The timeout for Promox API operations, e.g. clones. Defaults to 1 minute."
  type        = string
  default     = "1m"
}
