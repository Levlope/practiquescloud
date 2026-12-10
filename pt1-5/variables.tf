variable "region" {
  description = "Regió d'AWS on es desplegaran els recursos"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nom del projecte"
  type        = string
  default     = "pt15-lab"
}

variable "instance_count" {
  description = "Quantitat d'instàncies per cada subxarxa"
  type        = number
  default     = 1
}

variable "subnet_count" {
  description = "Quantitat de subxarxes per cada tipus (públiques i privades)"
  type        = number
  default     = 2
}

variable "instance_type" {
  description = "Tipus de la instància EC2"
  type        = string
  default     = "t3.micro"
}

variable "instance_ami" {
  description = "Cadena de text representant la imatge (AMI) d'AWS"
  type        = string
  default     = "ami-0c101f26f147fa7fd"
}

variable "create_s3_bucket" {
  description = "Indica si es crea el bucket S3 condicionalment"
  type        = bool
  default     = false
}

variable "vpc_cidr" {
  description = "Xarxa en notació CIDR per a la VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "my_ip" {
  description = "Xarxa en notació CIDR que representa la xarxa permesa per a connexió SSH"
  type        = string
  default     = "0.0.0.0/0"
}