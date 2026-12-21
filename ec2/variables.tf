variable "ami" {
  description = "ami id"
  type        = string
  default     = "ami-000f9342e411f0864"
}

variable "SG" {
  description = "SG"
  type        = string
  default     = "roboshop"
}

variable "cidr" {
  description = "ami id"
  #type        = int
  default     = "0.0.0.0/0"
}