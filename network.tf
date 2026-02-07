#network.tf
resource "yandex_vpc_network" "develop" {
  name = "develop-fops-${var.flow}"
}

resource "yandex_vpc_gateway" "nat_gateway" {
  name               = "fops-gateway-${var.flow}"
  shared_egress_gateway {}
}

resource "yandex_vpc_route_table" "rt" {
  name       = "fops-route-table-${var.flow}"
  network_id = yandex_vpc_network.develop.id

  static_route {
    destination_prefix = "0.0.0.0/0"
    gateway_id         = yandex_vpc_gateway.nat_gateway.id
  }
}

resource "yandex_vpc_subnet" "develop_a" {
  name           = "develop-fops-${var.flow}-ru-central1-a"
  zone           = "ru-central1-a"
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = ["10.0.1.0/24"]
  route_table_id = yandex_vpc_route_table.rt.id
}

resource "yandex_vpc_security_group" "cache_server" {
  name       = "cache-server-${var.flow}"
  network_id = yandex_vpc_network.develop.id

  # SSH
  ingress {
    description    = "SSH 0.0.0.0/0"
    protocol       = "TCP"
    v4_cidr_blocks = ["0.0.0.0/0"]
    from_port      = 22
    to_port        = 22
  }
  
  # Elasticsearch
  ingress {
    description    = "Elasticsearch 9200"
    protocol       = "TCP"
    v4_cidr_blocks = ["0.0.0.0/0"]
    from_port      = 9200
    to_port        = 9200
  }

  # Nginx
  ingress {
    description    = "Nginx 8080"
    protocol       = "TCP"
    v4_cidr_blocks = ["0.0.0.0/0"]
    from_port      = 8080
    to_port        = 8080
  }

 # Kibana
  ingress {
    description    = "Kibana 5601"
    protocol       = "TCP"
    v4_cidr_blocks = ["0.0.0.0/0"]
    from_port      = 5601
    to_port        = 5601
  }

# Logstash
  ingress {
    description    = "Logstash 5044"
    protocol       = "TCP"
    v4_cidr_blocks = ["0.0.0.0/0"]
    from_port      = 5044
    to_port        = 5044
  }

# Postgresql
  ingress {
    description    = "Postgresql 5044"
    protocol       = "TCP"
    v4_cidr_blocks = ["0.0.0.0/0"]
    from_port      = 5432
    to_port        = 5432
  }

  # Egress полный
  egress {
    description    = "ANY outbound"
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

output "security_group_id" {
  value = yandex_vpc_security_group.cache_server.id
}

output "subnets" {
  value = {
    a = yandex_vpc_subnet.develop_a.id
  }
}
