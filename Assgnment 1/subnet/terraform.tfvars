subnets = {
  subnet1 = {
    name             = "web-subnet"
    rg_name          = "dev-rg"
    vnet_name        = "dev-vnet"
    address_prefixes = ["10.0.1.0/24"]
  }
}