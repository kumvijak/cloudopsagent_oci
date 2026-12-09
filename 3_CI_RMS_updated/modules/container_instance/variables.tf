variable "compartment_id" {
  description = "Compartment OCID in which to create the container instance."
  type        = string
}

variable "availability_domain" {
  description = "Availability domain where the container instance will run."
  type        = string
}

variable "container_instance_display_name" {
  description = "Display name for the container instance."
  type        = string
}

variable "container_image_url" {
  description = "Container image URL, for example iad.ocir.io/namespace/repo:tag or docker.io/library/nginx:latest."
  type        = string
}

variable "container_display_name" {
  description = "Display name for the container inside the instance."
  type        = string
}

variable "environment_variables" {
  description = "Environment variables to inject into the container."
  type        = map(string)
  default     = {}
}

variable "shape" {
  description = "Container instance shape. Use a flexible shape supported by Container Instances."
  type        = string
  default     = "CI.Standard.E4.Flex"
}

variable "ocpus" {
  description = "Number of OCPUs to allocate to the container instance."
  type        = number
}

variable "memory_in_gbs" {
  description = "Amount of memory in GB to allocate to the container instance."
  type        = number
}

variable "subnet_id" {
  description = "Subnet OCID for the container instance VNIC."
  type        = string
}

variable "assign_public_ip" {
  description = "Whether to assign a public IP to the container instance VNIC."
  type        = bool
}
