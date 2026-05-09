resource "helm_release" "argocd" {
  name = "argocd"

  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argo-cd"
  version    = "9.5.13"

  namespace        = "argocd"
  create_namespace = true
  lint             = true
  wait             = true
  timeout          = 600

  values = [file("${path.module}/helm_values/argocd.yaml")]
}

resource "helm_release" "kube_prometheus_stack" {
  name = "kube-prometheus-stack"

  repository = "https://prometheus-community.github.io/helm-charts"
  chart      = "kube-prometheus-stack"
  version    = "84.5.0"

  namespace        = "monitoring"
  create_namespace = true
  lint             = true
  wait             = true
  timeout          = 600

  values = [file("${path.module}/helm_values/kube-prometheus-stack.yaml")]
}

resource "helm_release" "metrics_server" {
  name = "metrics-server"

  repository = "https://kubernetes-sigs.github.io/metrics-server/"
  chart      = "metrics-server"
  version    = "3.13.0"

  namespace        = "kube-system"
  create_namespace = false

  lint    = true
  wait    = true
  timeout = 120

  values = [file("${path.module}/helm_values/metrics-server.yaml")]
}

# ##############################
# local helm chart
# ##############################
resource "helm_release" "demo_web" {
  name  = "demo-web"
  chart = "${path.module}/../helm/demo-web"

  version = "0.1.0"

  namespace        = "demo"
  create_namespace = true
  lint             = true
  wait             = true
  timeout          = 300

  values = [file("${path.module}/helm_values/demo-web.yaml")]
}