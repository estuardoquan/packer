output "ipv4" {
  value = { for name, server in linode_instance.default : name => server.ipv4 }
}
