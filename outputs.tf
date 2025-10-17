output "public_ips" {
  description = "Public IPs of the VMs in order"
  value       = [for pip in azurerm_public_ip.vm_pip : pip.ip_address]
}

output "vm_names_roles" {
  value = [for i in azurerm_linux_virtual_machine.vm : {
    name = i.name
    role = i.tags["Role"]
  }]
}
