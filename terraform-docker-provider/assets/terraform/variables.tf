variable "nginx_image" {
  type        = string
  description = "Nginx imajı"
  default     = "nginx:1.25-alpine"
}

variable "nginx_count" {
  type        = number
  description = "Nginx instance sayısı"
  default     = 2
}
