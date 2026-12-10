include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../modules/cloudflare-redir"
}

inputs = {
  primary_domain = "sketchrow.com"
  # Apex is served by the sketchrow.com Worker custom domain (dawn-snow-c744),
  # which manages its own DNS record.
  primary_record_values = []
  redirect_domains      = ["sketchrow.com.au"]
  redirect_primary_www  = true

  mx_records = [
    { priority = 1, content = "smtp.google.com" },
  ]
  spf_includes = ["_spf.google.com"]

  # DKIM per domain -- generate a key for each in Google Admin.
  dkim_records = {
    "sketchrow.com" = [{
      selector = "google"
      value    = "v=DKIM1; k=rsa; p=MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEA39S527u3xx8DjJq4vkt0jTHhhtrdX1J8G8lRxPUmDFHF0VEFQ5J+pQpiFH7APnz0FWc9Qd8lI9yKp56BpAM9ZaI6pCue3BpcKaEL5BHQOeqmZpxSKkvncfp02To8sKARM8DnTQh/fZbYcslO91fSuXu9+z9EYCPkrOSmfK76C7JHUfwFd4TQT+FOx6nwuSAwCeknatmS0EqS1yNQdN7h9n4scpSEdyIJ1ACCJTn6ke/VkFblcY8AAZUbSzgQ6Z1GR/SbgPWAx2uD4goV7CnXZ10oR2lfUKUNGEvTbulUuJKJcgvJinaI2PyOGENZnblOrfC93oRChgpscU2SrKm7VwIDAQAB"
    }]
  }
}
