locals {
  kyma = {
    name                  = "kyma"
    plan                  = "sap-converged-cloud"
    region                = "eu-de-2"
    custom_administrators = []
    autoscaler = {
      min = 3
      max = 4
    }
    modules = [
      { name = "istio", channel = "regular" },
      { name = "api-gateway", channel = "regular" },
      { name = "btp-operator", channel = "regular" },
    ]
  }
}

resource "btp_subaccount_environment_instance" "kyma" {
  subaccount_id    = var.btp_subaccount
  name             = "${local.kyma.name}-kyma"
  environment_type = "kyma"
  service_name     = "kymaruntime"
  plan_name        = local.kyma.plan

  parameters = jsonencode({
    modules        = { list = local.kyma.modules }
    name           = local.kyma.name
    region         = local.kyma.region
    administrators = local.kyma.custom_administrators
    autoScalerMin  = local.kyma.autoscaler.min
    autoScalerMax  = local.kyma.autoscaler.max
  })

  timeouts = {
    create = "60m"
    update = "30m"
    delete = "60m"
  }
}
