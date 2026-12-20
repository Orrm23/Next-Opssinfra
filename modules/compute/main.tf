data "azurerm_subnet" "subnet" {
  for_each = var.virtual_machines

  name                 = var.subnets[each.value.subnet_key].name
  virtual_network_name = var.virtual_networks[var.subnets[each.value.subnet_key].virtual_network_key].name
  resource_group_name  = var.resource_groups[var.subnets[each.value.subnet_key].resource_group_key].name
}

resource "azurerm_network_interface" "nic" {
  for_each = var.virtual_machines

  name                = "${each.value.name}-nic"
  location            = var.resource_groups[each.value.resource_group_key].location
  resource_group_name = var.resource_groups[each.value.resource_group_key].name
  tags                = var.tags

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.subnet[each.key].id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_network_security_group" "web" {
  for_each = var.virtual_machines

  name                = "${each.value.name}-nsg"
  location            = var.resource_groups[each.value.resource_group_key].location
  resource_group_name = var.resource_groups[each.value.resource_group_key].name
  tags                = var.tags

  security_rule {
    name                       = "allow-http"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  security_rule {
    name                       = "allow-https"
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

resource "azurerm_network_interface_security_group_association" "web" {
  for_each = var.virtual_machines

  network_interface_id      = azurerm_network_interface.nic[each.key].id
  network_security_group_id = azurerm_network_security_group.web[each.key].id
}

resource "azurerm_linux_virtual_machine" "vm" {
  for_each = var.virtual_machines

  name                = each.value.name
  computer_name       = each.value.name
  location            = var.resource_groups[each.value.resource_group_key].location
  resource_group_name = var.resource_groups[each.value.resource_group_key].name
  size                = each.value.size
  admin_username      = each.value.admin_username
  admin_password      = var.admin_password

  disable_password_authentication = false
  network_interface_ids           = [azurerm_network_interface.nic[each.key].id]
  tags                            = var.tags

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }

}

resource "azurerm_virtual_machine_extension" "install_nginx" {
  for_each = var.virtual_machines

  name                       = "install-nginx"
  virtual_machine_id         = azurerm_linux_virtual_machine.vm[each.key].id
  publisher                  = "Microsoft.Azure.Extensions"
  type                       = "CustomScript"
  type_handler_version       = "2.1"
  auto_upgrade_minor_version = true

  protected_settings = jsonencode({
    script = base64encode(<<-SCRIPT
      #!/bin/bash
      set -e

      # Update package index and install NGINX
      apt-get update -y
      apt-get install -y nginx

      # Enable and start the NGINX service
      systemctl enable nginx
      systemctl start nginx
    SCRIPT
    )
  })
}
