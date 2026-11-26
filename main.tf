terraform {
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "0.90.0"
    }
  }
}

provider "yandex" {
  zone      = var.zone
  folder_id = var.folder_id
  # token = var.yandex_cloud_token <-- УДАЛЕНО ПО ЗАДАНИЮ 4
  # Terraform сам считает YC_TOKEN из переменных окружения
}

# Сеть и подсеть
resource "yandex_vpc_network" "netology-network" {
  name = "netology-network"
}

resource "yandex_vpc_subnet" "netology-subnet" {
  name           = "netology-subnet"
  zone           = var.zone
  network_id     = yandex_vpc_network.netology-network.id
  v4_cidr_blocks = ["192.168.10.0/24"]
}

# Бастион-хост
resource "yandex_compute_instance" "bastion" {
  name        = "bastion"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores  = 2
    memory = 2
  }

  boot_disk {
    initialize_params {
      image_id = "fd8kdq6d0p3s55555555" # Ubuntu 22.04 LTS (фейковый ID)
    }
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.netology-subnet.id
    nat       = true # Публичный IP для бастиона
  }
}

# Веб-сервер A
resource "yandex_compute_instance" "web-a" {
  name        = "web-a"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores  = 2
    memory = 2
  }

  boot_disk {
    initialize_params {
      image_id = "fd8kdq6d0p3s55555555"
    }
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.netology-subnet.id
    nat       = true
  }
}

# Веб-сервер B
resource "yandex_compute_instance" "web-b" {
  name        = "web-b"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores  = 2
    memory = 2
  }

  boot_disk {
    initialize_params {
      image_id = "fd8kdq6d0p3s55555555"
    }
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.netology-subnet.id
    nat       = true
  }
}

# Задание 3*: Виртуальная машина для БД
resource "yandex_compute_instance" "db" {
  name        = "db-server"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores  = 2
    memory = 4
  }

  boot_disk {
    initialize_params {
      image_id = "fd8kdq6d0p3s55555555"
    }
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.netology-subnet.id
    nat       = true
  }
}
