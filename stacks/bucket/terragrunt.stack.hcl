locals {
  account_vars = read_terragrunt_config(find_in_parent_folders("account.hcl"))
  account_id = local.account_vars.locals.account_id
}

unit "bucket" {
  source = "github.com/ssouthcity/infrastructure-catalog//units/cloudflare/bucket"
  path   = "bucket"

  values = {
    account_id = local.account_id
    name       = values.name
  }
}
