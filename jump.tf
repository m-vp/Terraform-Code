# resource "azurerm_public_ip" "jumpbox_pip" {
#   name                = "jumpbox-pip"
#   location            = azurerm_resource_group.example.location
#   resource_group_name = azurerm_resource_group.example.name

#   allocation_method = "Static"
#   sku               = "Standard"
# }

# resource "azurerm_network_interface" "jumpbox_nic" {
#   name                = "jumpbox-nic"
#   location            = azurerm_resource_group.example.location
#   resource_group_name = azurerm_resource_group.example.name

#   ip_configuration {
#     name                          = "internal"
#     subnet_id                     = azurerm_subnet.backend-subnet.id
#     private_ip_address_allocation = "Dynamic"
#     public_ip_address_id          = azurerm_public_ip.jumpbox_pip.id
#   }
# }


# resource "azurerm_network_security_group" "jumpbox_nsg" {
#   name                = "jumpbox-nsg"
#   location            = azurerm_resource_group.example.location
#   resource_group_name = azurerm_resource_group.example.name
# }

# resource "azurerm_network_security_rule" "allow_ssh" {
#   name                        = "allow-ssh"
#   priority                    = 100
#   direction                   = "Inbound"
#   access                      = "Allow"
#   protocol                    = "Tcp"
#   source_port_range           = "*"
#   destination_port_range      = "22"

#   source_address_prefix       = "*"
#   destination_address_prefix  = "*"

#   resource_group_name         = azurerm_resource_group.example.name
#   network_security_group_name = azurerm_network_security_group.jumpbox_nsg.name
# }


# resource "azurerm_network_interface_security_group_association" "jumpbox_assoc" {
#   network_interface_id      = azurerm_network_interface.jumpbox_nic.id
#   network_security_group_id = azurerm_network_security_group.jumpbox_nsg.id
# }

# resource "azurerm_linux_virtual_machine" "jumpbox" {
#   name                = "jumpbox-vm"
#   location            = azurerm_resource_group.example.location
#   resource_group_name = azurerm_resource_group.example.name
#   size                = "Standard_B1s"

#   admin_password = "Nloac8qm"
#   disable_password_authentication = false

#   admin_username = "adminuser"

#   network_interface_ids = [
#     azurerm_network_interface.jumpbox_nic.id
#   ]

 

#   source_image_reference {
#     publisher = "Canonical"
#     offer     = "0001-com-ubuntu-server-jammy"
#     sku       = "22_04-lts"
#     version   = "latest"
#   }

#   os_disk {
#     caching              = "ReadWrite"
#     storage_account_type = "Standard_LRS"
#   }
# }