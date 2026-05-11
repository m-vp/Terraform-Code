resource "azurerm_private_dns_zone" "backend_dns" {
  name                = "backend.internal"
  resource_group_name = azurerm_resource_group.example.name
}

resource "azurerm_private_dns_zone_virtual_network_link" "backend_dns_link" {
  name                  = "backend-dns-link"
  resource_group_name   = azurerm_resource_group.example.name
  private_dns_zone_name = azurerm_private_dns_zone.backend_dns.name
  virtual_network_id    = azurerm_virtual_network.example.id

  registration_enabled = false
}

resource "azurerm_private_dns_a_record" "backend_record" {
  name                = "@"   # backend.internal
  zone_name           = azurerm_private_dns_zone.backend_dns.name
  resource_group_name = azurerm_resource_group.example.name
  ttl                 = 300

  # records = ["10.0.4.4"]
  records = [
    azurerm_lb.backend_lb.frontend_ip_configuration[0].private_ip_address
  ]

  depends_on = [
    azurerm_lb.backend_lb
  ]

}