variable "object-example" {
  description = "example of a structual type"
  type = object({
    name    = string
    age     = number
    tags    = list(string)
    enabled = bool
  })

  default = {
    name    = "value"
    age     = 42
    tags    = ["a", "b", "c"]
    enabled = true
    # enabled = "invalid"
  }
}

output "example-object-age" {
  value = var.object-example.age
}

output "example-object" {
  value = var.object-example
}
