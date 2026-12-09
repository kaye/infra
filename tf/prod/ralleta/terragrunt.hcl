include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../modules/cloudflare-redir"
}

inputs = {
  primary_domain = "ralleta.com"
  primary_record_values = [
    "185.230.63.107"
  ]
  primary_record_proxied = false
  redirect_domains       = ["ralleta.com.au", "ralleta.au"]

  mx_records = [
    { priority = 1, content = "aspmx.l.google.com" },
    { priority = 5, content = "alt1.aspmx.l.google.com" },
    { priority = 5, content = "alt2.aspmx.l.google.com" },
    { priority = 10, content = "alt3.aspmx.l.google.com" },
    { priority = 10, content = "alt4.aspmx.l.google.com" },
  ]
  spf_includes = ["_spf.google.com"]

  # DKIM per domain -- generate a key for each in Google Admin.
  dkim_records = {
    # "ralleta.com" = [{ selector = "google", value = "v=DKIM1; k=rsa; p=..." }]
    # "ralleta.com.au" = [{ selector = "google", value = "v=DKIM1; k=rsa; p=..." }]
    # "ralleta.au" = [{ selector = "google", value = "v=DKIM1; k=rsa; p=..." }]
  }
}
