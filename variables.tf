variable "proxmox_api_url" {
  description = "URL de l'API Proxmox"
  type        = string
  default     = "https://10.5.250.1:8006/api2/json"
}

variable "proxmox_user" {
  description = "Utilisateur Proxmox pour Terraform"
  type        = string
  default     = "terraform@pve"
}

variable "proxmox_password" {
  description = "Mot de passe de l'utilisateur Terraform"
  type        = string
  sensitive   = true
}

variable "proxmox_node" {
  description = "Nom du nœud Proxmox"
  type        = string
  default     = "IaC"
}

variable "template_name" {
  description = "Nom du template à cloner"
  type        = string
  default     = "Ubun-Template"
}

variable "vm_name" {
  description = "Nom de la VM à créer"
  type        = string
}

variable "vm_cores" {
  description = "Nombre de CPU"
  type        = number
  default     = 2
}

variable "vm_memory" {
  description = "Quantité de RAM en MB"
  type        = number
  default     = 2048
}

variable "vm_disk_size" {
  description = "Taille du disque en GB"
  type        = string
  default     = "30G"
}

variable "vm_count" {
  type    = number
  default = 10
}

locals {
  vm_instances = [for i in range(var.vm_count) : "vm-iac-nathan-${i + 1}"]
}
