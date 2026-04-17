output "talos_controlplane_private_ips" {
  value = {
    for name, instance in aws_instance.talos_controlplane :
    name => instance.private_ip
  }
}

output "talos_worker_private_ips" {
  value = {
    for name, instance in aws_instance.talos_worker :
    name => instance.private_ip
  }
}