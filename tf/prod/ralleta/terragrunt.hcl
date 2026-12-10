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
    "ralleta.com" = [{
      selector = "google"
      value    = "v=DKIM1; k=rsa; p=MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEA39S527u3xx8DjJq4vkt0jTHhhtrdX1J8G8lRxPUmDFHF0VEFQ5J+pQpiFH7APnz0FWc9Qd8lI9yKp56BpAM9ZaI6pCue3BpcKaEL5BHQOeqmZpxSKkvncfp02To8sKARM8DnTQh/fZbYcslO91fSuXu9+z9EYCPkrOSmfK76C7JHUfwFd4TQT+FOx6nwuSAwCeknatmS0EqS1yNQdN7h9n4scpSEdyIJ1ACCJTn6ke/VkFblcY8AAZUbSzgQ6Z1GR/SbgPWAx2uD4goV7CnXZ10oR2lfUKUNGEvTbulUuJKJcgvJinaI2PyOGENZnblOrfC93oRChgpscU2SrKm7VwIDAQAB"
    }]
    "ralleta.au" = [{
      selector = "google"
      value    = "v=DKIM1; k=rsa; p=MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEArnKM9RrDwJ17KplHXB6LCCsuqGHtnYwH9Za/jalC3Rv7vxdcV+vrJfwEZ5/R36yVjxAr8QKDxlLv1pbKo0gOkGHMN3nL3Oyt36btrZFHzUmgOB9JlZzQfJyYT1aMr2hJEvWF6hTHrx4/hrya4BuaPt9nnG0BSkKkxbKppWaOghmoEMdTL8B7NoA2cuhHtUqDMWCGO7iwXyXW5qggzznrafQHtRGp0MIu28YjWsvFEd/kWb99Bspim4hB1oFpP1XmBvQWGN+h9B2pJ2fbLClR/w+/Aux0bquwPomdGzmkf/gYBesI9ggI84DHEywZZQP562+OjHe8mJwsylzvY+z5FQIDAQAB"
    }]
    "ralleta.com.au" = [{
      selector = "google"
      value    = "v=DKIM1; k=rsa; p=MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEA0U0VGG9uZWyRCbfLmREMZgbiqcKUg/Wq3J5h7fCCONGhgXS3BwYbvhvxoZ8LWVVeNnwS3E6sNGzFuzCEXbel0ZENzFW9EWVWlHsF0U3iIVt60C31mVz6XShFYfospSte1M+FNWn8Hf5rDf++t4I6+fxsRwcgtsPrPl7S0Eqktrd3roVtyBomH3NFraRHArNyM9YQyK58hGFruY7dG5JUUUws7iI3jC5hQxtEkKAKkpcf9LFqQPCQHYfpXclGXHkjvCuIu5qEgyWKnF3SJoKvQAt1oZFt5/AdmME3jiCshz7BTNdq1fPjsQlJQcEUoEY6b1HRr5ZIZrxeTMMJMu1mNQIDAQAB"
    }]
  }
}
