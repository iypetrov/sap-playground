resource "local_file" "kubeconfig" {
  content = provider::btp::download_kyma_kubeconfig(
    provider::btp::extract_kyma_kubeconfig_url(btp_subaccount_environment_instance.kyma.labels)
  )
  filename = ".kube/config"
}
