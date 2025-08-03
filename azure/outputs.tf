# Output values that will be displayed after terraform apply
# These provide important information about the created resources

output "resource_group_name" {
  description = "Name of the resource group"
  value       = azurerm_resource_group.main.name
}

output "resource_group_location" {
  description = "Location of the resource group"
  value       = azurerm_resource_group.main.location
}

output "virtual_network_name" {
  description = "Name of the virtual network"
  value       = azurerm_virtual_network.main.name
}

output "virtual_network_cidr" {
  description = "CIDR block of the virtual network"
  value       = azurerm_virtual_network.main.address_space[0]
}

output "public_subnet_name" {
  description = "Name of the public subnet"
  value       = azurerm_subnet.public.name
}

output "network_security_group_name" {
  description = "Name of the network security group"
  value       = azurerm_network_security_group.web_server.name
}

output "vm_name" {
  description = "Name of the virtual machine"
  value       = azurerm_linux_virtual_machine.web_server.name
}

output "vm_public_ip" {
  description = "Public IP address of the virtual machine"
  value       = azurerm_public_ip.main.ip_address
}

output "vm_private_ip" {
  description = "Private IP address of the virtual machine"
  value       = azurerm_network_interface.main.private_ip_address
}

output "web_server_url" {
  description = "URL to access the web server"
  value       = "http://${azurerm_public_ip.main.ip_address}"
}

output "storage_account_name" {
  description = "Name of the storage account"
  value       = azurerm_storage_account.static_files.name
}

output "storage_account_primary_endpoint" {
  description = "Primary endpoint of the storage account"
  value       = azurerm_storage_account.static_files.primary_blob_endpoint
}

output "storage_container_name" {
  description = "Name of the storage container"
  value       = azurerm_storage_container.static_files.name
}

output "available_locations" {
  description = "List of available Azure locations"
  value       = data.azurerm_locations.available.locations
}

output "vm_size" {
  description = "Size of the virtual machine"
  value       = azurerm_linux_virtual_machine.web_server.size
}

# SSH connection information
output "ssh_connection_command" {
  description = "SSH command to connect to the VM"
  value       = "ssh ${var.admin_username}@${azurerm_public_ip.main.ip_address}"
}

# Complex output showing resource relationships
output "infrastructure_summary" {
  description = "Summary of the created Azure infrastructure"
  value = {
    resource_group = {
      name     = azurerm_resource_group.main.name
      location = azurerm_resource_group.main.location
    }
    network = {
      vnet_name = azurerm_virtual_network.main.name
      vnet_cidr = azurerm_virtual_network.main.address_space[0]
      subnet_name = azurerm_subnet.public.name
      subnet_cidr = azurerm_subnet.public.address_prefixes[0]
    }
    vm = {
      name       = azurerm_linux_virtual_machine.web_server.name
      size       = azurerm_linux_virtual_machine.web_server.size
      public_ip  = azurerm_public_ip.main.ip_address
      private_ip = azurerm_network_interface.main.private_ip_address
      admin_user = var.admin_username
    }
    storage = {
      account_name    = azurerm_storage_account.static_files.name
      container_name  = azurerm_storage_container.static_files.name
      primary_endpoint = azurerm_storage_account.static_files.primary_blob_endpoint
    }
  }
}
