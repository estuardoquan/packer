locals {
  ssh_public_key = chomp(file(pathexpand("${var.ssh_key_file}.pub")))
  users = {
    for name, server in var.servers : name => {
      for user, o in server.users : user => merge(o, {
        ssh_authorized_keys = concat([local.ssh_public_key], [for k in o.ssh_authorized_keys : chomp(file(pathexpand("${k}.pub")))])
        hashed_passwd       = o.hashed_passwd_file == null ? null : chomp(file(pathexpand(o.hashed_passwd_file)))
        lock_passwd         = o.hashed_passwd_file == null
      })
    }
  }
  user_data = {
    for name, server in var.servers : name => templatefile("${path.module}/templates/user.yaml.tftpl", {
      hostname = server.domain == "" ? name : "${name}.${server.domain}"
      users    = local.users[name]
      packages = concat(var.default_packages, server.packages)
      runcmd   = server.runcmd
    })
  }
}
