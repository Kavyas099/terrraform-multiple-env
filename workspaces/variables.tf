variable "ami_id" {
  default = "ami-0220d79f3f480ecf5"
}

variable "common_tags" {
    type = map
    default = {
        project = "expense"
        environment = "dev"
    }
}

variable "project" {
  default = "expense"
}

variable "instance_type" {
  default = {
    dev = "t2.micro"
    prod= "t3.small"
  }
}