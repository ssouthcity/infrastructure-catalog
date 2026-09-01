locals {
  account_vars = read_terragrunt_config(find_in_parent_folders("account.hcl"))
  account_id = local.account_vars.locals.account_id
}

unit "bucket" {
  source                 = "../..//units/cloudflare/bucket"
  update_source_with_cas = true

  path = "bucket"

  values = {
    account_id = local.account_id
    name       = values.name
  }
}
