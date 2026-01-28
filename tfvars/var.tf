variable "zone_id" {
    default = ""
}

variable "name" {
    default = "kavyadev.shop"
}

variable "instances" {
    default = ["mysql" , "backend", "frontend"]
}

variable "project" {
    default = "expense"
}

variable "environment" {
    
}


variable "common_tags" {
    type = map
    default = {
        Project = "expense"
        Terraform = "true"
    }
}