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
      value    = "v=DKIM1; k=rsa; p=MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAsBM1TW++YU4phhFzvKs1W8XwHzF7Vm4BzuE9Rruq4UYRA3TyymS20B9nhrN0jjITHG/sTw1SxViIyTAfeXg1PPOjG6GWeIx2JFlPsN2oL/HW5r9miNPUS/qbF0RAfaddOoyxvSmGZxRJ5GkyzGF2NF7fwNi7iliKeldUD/l7quf/+e0l+kN0yuIBagY0wuXuMMvuBTmw0ZZJFWHgtaXWaq3AjcWCEju+WzLKeiF0k5gzTSzttXyMO10hrL0gmnhEFxOkiMhn81bpYx/U7uaa+zxJZ126HQ+ojzPHs1LcW9KVNxdrjqmTGC59ocI0WQ2TxGTNwz8SlAcems/M41c+vwIDAQAB"
    }]
    "sketchrow.com.au" = [{
      selector = "google"
      value    = "v=DKIM1; k=rsa; p=MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEArnKM9RrDwJ17KplHXB6LCCsuqGHtnYwH9Za/jalC3Rv7vxdcV+vrJfwEZ5/R36yVjxAr8QKDxlLv1pbKo0gOkGHMN3nL3Oyt36btrZFHzUmgOB9JlZzQfJyYT1aMr2hJEvWF6hTHrx4/hrya4BuaPt9nnG0BSkKkxbKppWaOghmoEMdTL8B7NoA2cuhHtUqDMWCGO7iwXyXW5qggzznrafQHtRGp0MIu28YjWsvFEd/kWb99Bspim4hB1oFpP1XmBvQWGN+h9B2pJ2fbLClR/w+/Aux0bquwPomdGzmkf/gYBesI9ggI84DHEywZZQP562+OjHe8mJwsylzvY+z5FQIDAQAB"
    }]
  }
}
