output "server_ids" {
  description = "EC2 instance IDs"

  value = {
    for name, server in module.server :
    name => server.instance_id
  }
}

output "server_public_ips" {
  description = "EC2 public IP addresses"

  value = {
    for name, server in module.server :
    name => server.public_ip
  }
}

output "server_private_ips" {
  description = "EC2 private IP addresses"

  value = {
    for name, server in module.server :
    name => server.private_ip
  }
}
