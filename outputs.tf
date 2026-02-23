output "vm_names" {
  description = "Nom de la VM créée"
  value       = [for vm in proxmox_vm_qemu.vms : vm.name]
}

output "vm_id" {
  description = "ID Proxmox de la VM"
  value       = [for vm in proxmox_vm_qemu.vms : vm.vmid]
}

output "vm_count" {
  description = "Nombre de VMs"
  value       = length(proxmox_vm_qemu.vms)
}
