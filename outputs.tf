output "bastion_public_ip" {
  value = yandex_compute_instance.bastion.network_interface[0].nat_ip_address
}

output "web_a_public_ip" {
  value = yandex_compute_instance.web-a.network_interface[0].nat_ip_address
}

output "web_b_public_ip" {
  value = yandex_compute_instance.web-b.network_interface[0].nat_ip_address
}

output "db_public_ip" {
  value = yandex_compute_instance.db.network_interface[0].nat_ip_address
}
