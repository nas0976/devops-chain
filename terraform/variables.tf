variable "server_name" {
  type        = string
  description = "Nom de la machine cible dans l'inventaire Ansible"
}

variable "server_ip" {
  type        = string
  description = "Adresse IP de la machine cible"
}

variable "ssh_user" {
  type        = string
  default     = "naruto"
  description = "Utilisateur SSH pour Ansible"
}

variable "env_name" {
  type        = string
  default     = "lab"
  description = "Environnement cible (lab, staging, prod)"
}
