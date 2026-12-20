module "aiops" {
  source      = "../../modules/aiops_core"
  environment = "dev"
  location    = var.location
  tags        = var.tags
}
