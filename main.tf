resource "local_file" "hello" {
  filename = "${path.module}/hello.txt"
  content  = "Hello Terraform! vanakam "
}

resource "random_string" "random_suffix" {
  length  = 8
  special = false
}

resource "local_file" "random_file" {
  filename = "${path.module}/random-${random_string.random_suffix.result}.txt"
  content  = "This file was created with a random suffix: ${random_string.random_suffix.result}\n"
}
