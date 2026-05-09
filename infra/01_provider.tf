provider "helm" {
  kubernetes = {
    config_path = "~/.kube/config" # use local context
  }
}
