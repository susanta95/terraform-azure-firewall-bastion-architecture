location            = "Central India"
resource_group_name = "rg-firewall-bastion"

tags = {
  Environment = "Production"
  Project     = "Azure Firewall Bastion"
  Owner       = "Susanta"
}

virtual_network ={
  "vnet-firewall-bastion" = {
    address_space = ["10.20.0.0/16"]
    subnets={
      AzureFirewallSubnet = {
        address_prefixes = ["10.20.1.0/24"]
      }
      AzureBastionSubnet = {
        address_prefixes = ["10.20.2.0/24"]
      }
      Management-Subnet = {
        address_prefixes = ["10.20.3.0/24"]
      }
      Application-Subnet = {
        
        address_prefixes = ["10.20.4.0/24"]
      }
      Database-Subnet  = {
        address_prefixes = ["10.20.5.0/24"]
      }
    }
}
}

network_security_groups = {
  management = {
    name = "nsg-management"
    subnet_name = "Management-Subnet"
    rules = {
      Allow-RDP = {
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "3389"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }

      Allow-SSH = {
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
  }

  application = {
    name = "nsg-application"
    subnet_name = "Application-Subnet"
    rules = {
      Allow-HTTP = {
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }

      Allow-HTTPS = {
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "443"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
  }

  database = {
    name = "nsg-database"
    subnet_name = "Database-Subnet"
    rules = {
      Allow-SQL = {
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "1433"
        source_address_prefix      = "10.20.4.0/24"
        destination_address_prefix = "*"
      }
    }
  }
}

route_tables = {
  Management = {
    name = "rt-management"
    routes = {
      Default-Route = {
        address_prefix         = "0.0.0.0/0"
        next_hop_type          = "VirtualAppliance"
        next_hop_in_ip_address = "10.20.1.4"
      }
    }
  }

  Application = {
    name = "rt-application"
    routes = {
      Default-Route = {
        address_prefix         = "0.0.0.0/0"
        next_hop_type          = "VirtualAppliance"
        next_hop_in_ip_address = "10.20.1.4"
      }
    }
  }

  Database = {
    name = "rt-database"
    routes = {
      Default-Route = {
        address_prefix         = "0.0.0.0/0"
        next_hop_type          = "VirtualAppliance"
        next_hop_in_ip_address = "10.20.1.4"
      }
    }
  }
}
public_ip_details = {
  firewall = {
    name = "pip-firewall"
    allocation_method = "Static"
    sku = "Standard"
  }
  bastion = {
    name = "pip-bastion"
    allocation_method = "Static"
    sku = "Standard"
  }
}

firewall_policy = {
  "name" = "fw-policy-prod"
  sku = "Standard"
}

firewall = {
  name = "azfw-prod"
  sku_name = "AZFW_VNet"
  sku_tier = "Standard"
  ip_configuration_name = "fw-ipconfig"
  subnet_name = "AzureFirewallSubnet"
  public_ip_key = "firewall"
}

firewall_rule_collection_group = {
  name = "default-rcg"
  priority = 100
  network_rule_collections = {
    "RDP" = {
      name = "rdp-rule-collection"
      action = "Allow"
      priority = 100
      rules = {
        "Allow-RDP" = {
          name = "allow-rdp"
          source_addresses = ["*"]
          destination_addresses = ["*"]
          destination_ports = ["3389"]
          protocols = ["TCP"]
        }
      }
    }
      "SSH" = {
        name = "ssh-rule-collection"
        action = "Allow"
        priority = 101
        rules = {
          "Allow-SSH" = {
            name = "allow-ssh"
            source_addresses = ["*"]
            destination_addresses = ["*"]
            destination_ports = ["22"]
            protocols = ["TCP"]
          }
        }
      }
    }
  application_rule_collections = {
    "application-rules" = {
      name = "app-rule-collection"
      action = "Allow"
      priority = 200
      rules = {
        "Allow-Github" = {
          name = "allow-github"
          source_addresses = ["*"]
          destination_fqdns = ["github.com"]
          protocols = [
            {
              type = "Http"
              port = 80
            },
            {
              type = "Https"
              port = 443
            }
          ]
        }
        "Allow-Microsoft-Learn" = {
          name = "allow-microsoft"
          source_addresses = ["*"]
          destination_fqdns = ["learn.microsoft.com"]
          protocols = [
            {
              type = "Http"
              port = 80
            },
            {
              type = "Https"
              port = 443
            }
          ]
        }
        "Allow-Docker" = {
          name = "allow-docker"
          source_addresses = ["*"]
          destination_fqdns = ["download.docker.com"]
          protocols = [
            {
              type = "Http"
              port = 80
            },
            {
              type = "Https"
              port = 443
            }
          ]
        }
    }
  }
}
}

bastion = {
  name = "bastion-prod"
  ip_configuration_name = "bastion-ipconfig"
  subnet_name = "AzureBastionSubnet"
  public_ip_address_key = "bastion"
}

nic ={
  management = {
    name = "nic-management"
    ip_configuration_name = "nic-management-ipconfig"
    subnet_name = "Management-Subnet"
    private_ip_address_allocation = "Dynamic"
  }
  application = {
    name = "nic-application"
    ip_configuration_name = "nic-application-ipconfig"
    subnet_name = "Application-Subnet"
    private_ip_address_allocation = "Dynamic"
  }
}

windows_vm = {
  management = {
    name = "winvm-mgmt"
    size = "Standard_B2as_v2"
    admin_username = "azureuser"
    admin_password = "P@ssw0rd1234!"
    network_interface_keys = "management"
    os_disk = {
      name = "winvm-management-osdisk"
      caching = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }   
    source_image_reference = {
      publisher = "MicrosoftWindowsServer"
      offer     = "WindowsServer"
      sku       = "2019-Datacenter"
      version   = "latest"
    }
  }
}

linux_vm = {
  application = {
    name = "linuxvm-app"
    size = "Standard_B2as_v2"
    admin_username = "azureuser"
    admin_password = "P@ssw0rd1234!"
    network_interface_keys = "application"
    os_disk = {
      name = "linuxvm-application-osdisk"
      caching = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }
    source_image_reference = {
  publisher = "Canonical"
  offer     = "ubuntu-24_04-lts"
  sku       = "server"
  version   = "latest"
}
    }
  }

