variable "archvm" {
  type = map(object({
    vm_name              = string
    resource_group_name  = string
    location             = string
    nic_name             = string
    os_type              = string
    size                 = string
    admin_username       = string
    admin_password       = string
  }))
  description = "Map of Virtual Machines with OS Type details"
}