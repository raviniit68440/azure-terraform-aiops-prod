module "aiops" {
  source      = "../../modules/aiops_core"
  environment = "prod"
  location    = var.location
  tags        = var.tags
}
