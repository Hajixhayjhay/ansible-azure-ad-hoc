variable "location" {
  description = "Azure location"
  type        = string
  default     = "Australia East"
}

variable "vm_size" {
  description = "Size of the VM"
  type        = string
  default     = "Standard_B1s"
}

variable "admin_username" {
  description = "Admin username for VMs"
  type        = string
  default     = "azureuser"
}

variable "ssh_pub_key_path" {
  description = "Path to SSH public key"
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}

variable "vm_count" {
  description = "Number of VMs to create"
  type        = number
  default     = 3
}

variable "roles" {
  description = "Roles assigned to VMs by index"
  type        = list(string)
  default     = ["web", "app", "db"]
}

variable "vnet_cidr" {
  description = "CIDR block for the Azure Virtual Network"
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_cidr" {
  description = "CIDR block for the Azure subnet"
  type        = string
  default     = "10.0.1.0/24"
}
