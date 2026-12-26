# Non-secret build values for CI. The pipeline copies this file to
# variables.pkrvars.hcl and appends proxmox_token / ssh_password from
# GitLab CI variables — see .gitlab-ci.yml.

# Proxmox Connection
proxmox_url              = "https://proxmox-01.home.rottlr.de:8006/api2/json"
proxmox_username         = "packer@pve!ci"
insecure_skip_tls_verify = false
proxmox_node             = "proxmox-01"

# Limits of the Proxmox login: it may only touch VMs in this pool, and only
# ISOs on this storage. See "Proxmox login" in README.md.
proxmox_pool     = "packer"
iso_storage_pool = "packer"

# ISO Configuration
iso_file = "packer:iso/rhel-9.8-x86_64-dvd.iso"

# VM Configuration
vm_id         = 9001
vm_name       = "rhel9-packer-build"
template_name = "rhel-9-template"

# Hardware Configuration
cpu_cores   = 4
cpu_sockets = 1
memory      = 4096
disk_size   = "10G"

# Storage and Network
storage_pool   = "local-zfs"
network_bridge = "vmbr1"

# SSH Configuration
# The password comes from CI and must match the packer user's hash in
# kickstart/ks.cfg.
ssh_username = "packer"
