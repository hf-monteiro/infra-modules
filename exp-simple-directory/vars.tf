# Variables for configuring AWS Directory Service

# Directory name
variable "name" {
  description = "Short (NetBIOS) name of the directory, e.g. CORP."
  type        = string
}

# Directory size
variable "size" {
  description = "The size of directory to create. Valid values are 'Small' and 'Large'."
  type        = string
  default     = "Small"

  validation {
    condition     = contains(["Small", "Large"], var.size)
    error_message = "size must be \"Small\" or \"Large\"."
  }
}

# Directory edition
variable "edition" {
  description = "The directory edition, used only for MicrosoftAD directories. Valid values are 'Standard' and 'Enterprise'."
  type        = string
  default     = "Standard"

  validation {
    condition     = contains(["Standard", "Enterprise"], var.edition)
    error_message = "edition must be \"Standard\" or \"Enterprise\"."
  }
}

# Domain name
variable "domain_name" {
  description = "The domain name for the directory."
  type        = string
}

# Domain admin password
variable "password" {
  description = "The password to use for the domain service. It is recommended to use a secure method for managing the password."
  type        = string
}

# VPC ID
variable "vpc_id" {
  description = "The VPC ID to create the directory in. The VPC must be configured with private subnets for directory communication."
  type        = string
}

# Subnets
variable "subnets" {
  description = "The subnets to use for the directory. These should be private subnets to ensure secure communication within the VPC."
  type        = list(string)
}

# Deployment environment, used for tagging
variable "env" {
  description = "The name of the environment, such as prod, dev, etc."
  type        = string
}
