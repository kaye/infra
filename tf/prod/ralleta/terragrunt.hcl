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
    { priority = 1, content = "smtp.google.com" },
  ]
  spf_includes = ["_spf.google.com"]

  dkim_records = {
    "ralleta.com" = [{
      selector = "google"
      value    = "v=DKIM1; k=rsa; p=MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEA39S527u3xx8DjJq4vkt0jTHhhtrdX1J8G8lRxPUmDFHF0VEFQ5J+pQpiFH7APnz0FWc9Qd8lI9yKp56BpAM9ZaI6pCue3BpcKaEL5BHQOeqmZpxSKkvncfp02To8sKARM8DnTQh/fZbYcslO91fSuXu9+z9EYCPkrOSmfK76C7JHUfwFd4TQT+FOx6nwuSAwCeknatmS0EqS1yNQdN7h9n4scpSEdyIJ1ACCJTn6ke/VkFblcY8AAZUbSzgQ6Z1GR/SbgPWAx2uD4goV7CnXZ10oR2lfUKUNGEvTbulUuJKJcgvJinaI2PyOGENZnblOrfC93oRChgpscU2SrKm7VwIDAQAB"
    }]
    "ralleta.au" = [{
      selector = "google"
      value    = "v=DKIM1; k=rsa; p=MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEA1QP9+VNFWvGaj0ciLT4N0unJ5kczu7zHAavpFIJmEmjrB6vKLcU/GmFpWMdcSeyYhvjTfGs5WqsHcVARI7Et5hK00D/WZubNq9qyoiRtW1UP10+4G1TnAw4P4iVyZUvBttbZnUy0svQiVSddWV+w+MZUTmo16ZXlow5ql8bbQcE8hMDhewp+lHurBgXDr63mdGmDAHP4hROOX3E3DJ/yu1hwvADpoJZMpK/y1XZpf+cjdM2SlEv6K89z7HLzJS6PfDlyuc+VKsrqtvhMHR8LuMs4IXs9tJILLSWNpZv5T1FXWRgulq9bNNj2tVyHGQHn77jXmAAIes2dnStDOXInJwIDAQAB"
    }]
    "ralleta.com.au" = [{
      selector = "google"
      value    = "v=DKIM1; k=rsa; p=MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEA0U0VGG9uZWyRCbfLmREMZgbiqcKUg/Wq3J5h7fCCONGhgXS3BwYbvhvxoZ8LWVVeNnwS3E6sNGzFuzCEXbel0ZENzFW9EWVWlHsF0U3iIVt60C31mVz6XShFYfospSte1M+FNWn8Hf5rDf++t4I6+fxsRwcgtsPrPl7S0Eqktrd3roVtyBomH3NFraRHArNyM9YQyK58hGFruY7dG5JUUUws7iI3jC5hQxtEkKAKkpcf9LFqQPCQHYfpXclGXHkjvCuIu5qEgyWKnF3SJoKvQAt1oZFt5/AdmME3jiCshz7BTNdq1fPjsQlJQcEUoEY6b1HRr5ZIZrxeTMMJMu1mNQIDAQAB"
    }]
  }
}
