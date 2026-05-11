resource "azurerm_virtual_network" "example" {
  name                = "example-network"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name
  address_space       = ["10.0.0.0/16"]

  tags = {
    environment = "Production"
  }
}

resource "azurerm_subnet" "lb-subnet" {
    name = "subnet1"
    resource_group_name = azurerm_resource_group.example.name
    virtual_network_name = azurerm_virtual_network.example.name
    address_prefixes = ["10.0.1.0/24"]
}



resource "azurerm_subnet" "frontend-subnet" {
    name = "subnet2"
    resource_group_name = azurerm_resource_group.example.name
    virtual_network_name = azurerm_virtual_network.example.name
    address_prefixes = ["10.0.2.0/24"]
}

resource "azurerm_subnet" "backend-subnet" {
    name = "subnet3"
    resource_group_name = azurerm_resource_group.example.name
    virtual_network_name = azurerm_virtual_network.example.name
    address_prefixes = ["10.0.3.0/24"]
}


resource "azurerm_subnet" "backend-lb-subnet" {
    name = "subnet4"
    resource_group_name = azurerm_resource_group.example.name
    virtual_network_name = azurerm_virtual_network.example.name
    address_prefixes = ["10.0.4.0/24"]
}



resource "azurerm_network_security_group" "lb-subnet-nsg" {
  name                = "nsg1"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name

  security_rule {
    name                       = "test123"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  tags = {
    environment = "Production"
  }
}

resource "azurerm_subnet_network_security_group_association" "ex1" {
  subnet_id                 = azurerm_subnet.lb-subnet.id 
  network_security_group_id = azurerm_network_security_group.lb-subnet-nsg.id
}


resource "azurerm_network_security_group" "frontend-subnet-nsg" {
  name                = "nsg2"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name

  security_rule {
    name                       = "test123"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  tags = {
    environment = "Production"
  }
}

resource "azurerm_subnet_network_security_group_association" "ex2" {
  subnet_id                 = azurerm_subnet.frontend-subnet.id 
  network_security_group_id = azurerm_network_security_group.frontend-subnet-nsg.id 
}


resource "azurerm_network_security_group" "backend-subnet-nsg" {
  name                = "nsg3"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name

  security_rule {
    name                       = "test123"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  tags = {
    environment = "Production"
  }
}

resource "azurerm_subnet_network_security_group_association" "ex3" {
  subnet_id                 = azurerm_subnet.backend-subnet.id
  network_security_group_id = azurerm_network_security_group.backend-subnet-nsg.id
}


resource "azurerm_network_security_group" "backend-lb-subnet-nsg" {
  name                = "nsg4"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name

  security_rule {
    name                       = "test123"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  tags = {
    environment = "Production"
  }
}

resource "azurerm_subnet_network_security_group_association" "ex4" {
  subnet_id                 = azurerm_subnet.backend-lb-subnet.id
  network_security_group_id = azurerm_network_security_group.backend-lb-subnet-nsg.id
}


