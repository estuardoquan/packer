// Linodes //
variable "servers" {
  type = map(object({
    region = string
    // label of the private image built by packer; the newest one is used
    template = string
    domain = optional(string, "")
    // HARDWARE
    type = optional(string, "g6-nanode-1")
    swap_size = optional(number, 512)
    // NETWORK
    net = optional(object({
      private_ip = optional(bool, false)
      firewall_id = optional(number)
    }), {})
    // ACCOUNT
    users = optional(map(object({
      shell = optional(string, "bash")
      groups = optional(list(string), [])
      hashed_passwd_file = optional(string)
      ssh_authorized_keys = optional(list(string), [
        "~/.ssh/id_workstation"
      ])
    })), {})
    tags = optional(list(string), [])
    packages = optional(list(string), [])
    runcmd = optional(list(string), [])
  }))
}

variable "ssh_key_file" {
  type    = string
  default = "~/.ssh/id_ed25519"
}

variable "default_packages" {
  type = list(string)
  default = []
}
