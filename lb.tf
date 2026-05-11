resource "azurerm_lb" "lb1" {
  name                = "LoadBalancer"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name
  sku = "Standard"

  frontend_ip_configuration {
    name                 = "PublicIPAddress"
    public_ip_address_id = azurerm_public_ip.lb.id
  }
}

resource "azurerm_public_ip" "lb" {
  name                = "frontend-lb-ip"
  resource_group_name = azurerm_resource_group.example.name
  location            = azurerm_resource_group.example.location
  allocation_method   = "Static"
  sku = "Standard"

  tags = {
    environment = "Production"
  }
}



resource "azurerm_lb_backend_address_pool" "pool1" {
  loadbalancer_id = azurerm_lb.lb1.id
  name            = "BackEndAddressPool"
}




resource "azurerm_lb_probe" "probe1" {
  loadbalancer_id = azurerm_lb.lb1.id
  name            = "ssh-running-probe"
  port            = 3000
}

resource "azurerm_lb_rule" "example" {
  loadbalancer_id                = azurerm_lb.lb1.id
  name                           = "LBRule"
  protocol                       = "Tcp"
  frontend_port                  = 80
  backend_port                   = 3000
  frontend_ip_configuration_name = "PublicIPAddress" #shud be same as what u mentioned in frontend_ip_configuration block of azurerm_lb resource
  backend_address_pool_ids       = [azurerm_lb_backend_address_pool.pool1.id]
  probe_id = azurerm_lb_probe.probe1.id
}




################backend lb #########################################
resource "azurerm_lb" "backend_lb" {
  name                = "backend-lb"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name
  sku                 = "Standard"

  frontend_ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.backend-lb-subnet.id
    private_ip_address_allocation = "Static"
    private_ip_address            = "10.0.4.4"
  }
}


resource "azurerm_lb_backend_address_pool" "pool2" {
  loadbalancer_id = azurerm_lb.backend_lb.id
  name            = "BackEndAddressPool"
}




resource "azurerm_lb_probe" "probe2" {
  loadbalancer_id = azurerm_lb.backend_lb.id
  name            = "ssh-running-probe"
  port            = 5000
}

resource "azurerm_lb_rule" "rule2" {
  loadbalancer_id                = azurerm_lb.backend_lb.id
  name                           = "LBRule"
  protocol                       = "Tcp"
  frontend_port                  = 5000
  backend_port                   = 5000
  frontend_ip_configuration_name = "internal" #shud be same as what u mentioned in frontend_ip_configuration block of azurerm_lb resource
  backend_address_pool_ids       = [azurerm_lb_backend_address_pool.pool2.id]
  probe_id = azurerm_lb_probe.probe2.id
}