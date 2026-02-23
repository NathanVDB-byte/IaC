resource "proxmox_vm_qemu" "vms" {
  for_each = toset(local.vm_instances)
  
  name        = each.value
  target_node = var.proxmox_node
  clone       = var.template_name
  
  # SCSI Single
  scsihw = "virtio-scsi-single"

  # Configuration CPU et RAM
  memory  = var.vm_memory

  cpu {
    cores   = var.vm_cores
    sockets = 1
  }

  # Serial socket
  serial {
    id   = 0
    type = "socket"
  }
  
  vga {
    type = "serial0"
  }  
  
  # Configuration réseau
  network {
    id     = 0
    model  = "virtio"
    bridge = "vmbr0"
  }

  # Force disque bootable après clone
  bootdisk = "scsi0"
  
  # Configuration disque
  disk {
    slot   = "scsi0"
    storage = "local-lvm"
    type    = "disk"
    size    = var.vm_disk_size
    format = "raw"
  }
  
  # Configuration IP (DHCP)
  ipconfig0 = "ip=dhcp"
  
  # Options supplémentaires
  agent    = 0
  onboot   = true
  boot     = "order=scsi0"
  
  # Permet de démarrer la VM après création
  automatic_reboot = false
}
