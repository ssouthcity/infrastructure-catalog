include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source                 = "../../..//modules/cloudflare/bucket"
  update_source_with_cas = true
}

inputs = {
  # Required inputs
  name       = values.name
  account_id = values.account_id

  # Optional inputs
}
