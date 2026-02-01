resource "yandex_compute_instance" "rest-api-vm1" {
  name = "rest-api-vm1"
  platform_id = "standard-v3"
  zone = "${var.av_zone}"
  
  resources {
    cores = "2"
    memory = "2"
  }

  boot_disk {
    disk_id = yandex_compute_disk.boot-disk-vm1.id
  }

  network_interface {
    subnet_id = "fl8efl4bsmutctevj8lg"
    nat = true
  }

  metadata = {
    fqdn = "rest-api-vm1.${var.service_dns_zone}"
    user-data = "#cloud-config\nusers:\n  - name: damir\n    groups: sudo\n    shell: /bin/bash\n    sudo: 'ALL=(ALL) NOPASSWD:ALL'\n    ssh_authorized_keys:\n      - ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPlR+w0APFTbzNusaeURSIbwp9cdS7cmrTQD/QfCMS4C user@DESKTOP-SB6KFVO" 
  }
}
