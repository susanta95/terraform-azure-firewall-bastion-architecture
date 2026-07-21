variable "name"{
    description ="Name Of Windows VM"
    type = string
}
variable "location"{
    description ="Location Of Windows VM"
    type = string
}

variable "resource_group_name"{
    description ="Resource Group Name Of Windows VM"
    type = string
}

variable "size"{
    description ="Size Of Windows VM"
    type = string
}

variable "admin_username"{
    description ="Admin Username Of Windows VM"
    type = string
}
variable "admin_password"{
    description ="Admin Password Of Windows VM"
    type = string
}
variable "network_interface_ids"{
    description ="Network Interface Ids Of Windows VM"
    type = list(string)
}

variable "computer_name"{
    description ="Computer Name Of Windows VM"
    type = string
}

variable "os_disk"{
    description ="OS Disk Of Windows VM"
    type =object({
        name = string
        caching = string
        storage_account_type = string
    })
}

variable "source_image_reference"{
    description ="Source Image Reference Of Windows VM"
    type =object({
        publisher = string
        offer     = string
        sku       = string
        version   = string
    })
}
