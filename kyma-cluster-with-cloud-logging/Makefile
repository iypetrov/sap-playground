.PHONY: help
help: ## Display this help.
	@awk 'BEGIN {FS = ":.*##"; printf "\nUsage:\n  make \033[36m<target>\033[0m\n"} /^[a-zA-Z_0-9-]+:.*?##/ { printf "  \033[36m%-30s\033[0m %s\n", $$1, $$2 } /^##@/ { printf "\n\033[1m%s\033[0m\n", substr($$0, 5) } ' $(MAKEFILE_LIST)

.PHONY: login
login: ## Log in to SAP BTP.
	@/usr/local/bin/btp login --sso

.PHONY: fmt
fmt: ## Format the *.tf files.
	@terraform fmt

.PHONY: init
init: ## Set up all the local data necessary to run Terraform.
	@terraform init -upgrade

.PHONY: validate
validate: ## Run basic validation instead of expensive plan.
	@terraform validate

.PHONY: plan
plan: ## Generate a Terraform plan.
	@USE_BTPCLI_SESSION=true terraform plan -out=tfplan

.PHONY: apply
apply: ## Apply the Terraform plan.
	@USE_BTPCLI_SESSION=true terraform apply -auto-approve tfplan

.PHONY: destroy
destroy: ## Destroy all Terraform resources.
	@USE_BTPCLI_SESSION=true terraform destroy -auto-approve

.PHONY: kubectl
kubectl: ## kubectl wrapper that uses the Kyma cluster kubeconfig.
	@kubectl --kubeconfig=.kube/config $(ARGS)
