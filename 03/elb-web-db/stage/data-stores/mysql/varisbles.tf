variable "dbuser" {
  description = "The username for the database"
  type        = string
  sensitive   = true
  default = "user01"
}

variable "dbpassword" {
  description = "The password for the database"
  type        = string
  sensitive   = true
  default = "soldesk1."
}

