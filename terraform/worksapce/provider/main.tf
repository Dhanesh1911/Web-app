terraform {
  required_version = ">= 1.5.0, < 2.0.0"

  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

resource "random_pet" "name" {
  length = 2
}

resource "random_integer" "number" {
  min = 1000
  max = 9999
}

resource "local_file" "demo" {
  filename = "${path.module}/output.txt"
  content  = "Generated name: ${random_pet.name.id}-${random_integer.number.result}"
}

output "generated_name" {
  value = "${random_pet.name.id}-${random_integer.number.result}"
}