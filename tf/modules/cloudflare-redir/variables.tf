variable "primary_domain" {
  description = "The domain that gets the real A record (all other domains redirect to it)."
  type        = string
}

variable "primary_record_values" {
  description = "IPv4 addresses the primary domain's apex A records should point to."
  type        = list(string)
}

variable "primary_record_proxied" {
  description = "Whether the primary A record is proxied through Cloudflare."
  type        = bool
  default     = true
}

variable "mx_records" {
  description = "MX records created at the apex of every domain (primary and redirect)."
  type = list(object({
    priority = number
    content  = string
  }))
  default = []
}

variable "spf_includes" {
  description = "SPF 'include' mechanisms merged into one SPF TXT record at the apex of every domain."
  type        = list(string)
  default     = []
}

variable "redirect_domains" {
  description = "Domain names that should redirect to var.primary_domain instead of hosting content."
  type        = list(string)
}

variable "redirect_status_code" {
  description = "HTTP status code used by the redirect rules."
  type        = number
  default     = 301
}

variable "dkim_records" {
  description = "DKIM keys per domain (primary or redirect), keyed by domain name. Each domain needs its own key, e.g. from Google Admin > Gmail > Authenticate email."
  type = map(list(object({
    selector = string
    value    = string # e.g. "v=DKIM1; k=rsa; p=MIIBIjAN..."
  })))
  default = {}

  validation {
    condition     = alltrue([for d in keys(var.dkim_records) : contains(concat([var.primary_domain], var.redirect_domains), d)])
    error_message = "dkim_records keys must be var.primary_domain or one of var.redirect_domains."
  }
}

variable "redirect_primary_www" {
  description = "Create a proxied www CNAME on the primary domain and redirect www.<primary> to the apex."
  type        = bool
  default     = false
}
