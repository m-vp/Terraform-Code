resource "azurerm_linux_virtual_machine_scale_set" "frontend-vmss" {
  name                = "frontend-vmss"
  resource_group_name = azurerm_resource_group.example.name
  location            = azurerm_resource_group.example.location
  sku                 = "Standard_B2ls_v2"
  instances           = 1

  admin_username = "adminuser"
  admin_password = "Nloac8qm"

  disable_password_authentication = false

  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }

  os_disk {
    storage_account_type = "Standard_LRS"
    caching              = "ReadWrite"
  }

  network_interface {
    name    = "example"
    primary = true

    ip_configuration {
      name      = "internal"
      primary   = true
      subnet_id = azurerm_subnet.frontend-subnet.id

      load_balancer_backend_address_pool_ids = [
        azurerm_lb_backend_address_pool.pool1.id
      ]
    }
  }

  upgrade_mode = "Automatic"

  depends_on = [
    azurerm_nat_gateway.nat,
    azurerm_private_dns_zone_virtual_network_link.backend_dns_link,
    azurerm_subnet.frontend-subnet
  ]
}


resource "azurerm_virtual_machine_scale_set_extension" "vmss_script" {
  name                         = "vmss-init"
  virtual_machine_scale_set_id = azurerm_linux_virtual_machine_scale_set.frontend-vmss.id

  publisher            = "Microsoft.Azure.Extensions"
  type                 = "CustomScript"
  type_handler_version = "2.1"

  protected_settings = jsonencode({
    script = base64encode(
      file("script1.sh")
    )
  })
}