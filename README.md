# Demo_Terraform_Helm_Integration

```sh
terraform -chdir=infra init
terraform -chdir=infra fmt && terraform -chdir=infra validate
terraform -chdir=infra plan

terraform -chdir=infra apply -auto-approve

# confirm in helm
helm list -A
# NAME    NAMESPACE       REVISION        UPDATED                                 STATUS          CHART             APP VERSION
# argocd  argocd          1               2026-05-08 22:21:01.4725838 -0400 EDT   deployed        argo-cd-9.5.13    v3.4.1

helm status argocd -n argocd
# NAME: argocd
# LAST DEPLOYED: Fri May  8 22:36:49 2026
# NAMESPACE: argocd
# STATUS: deployed
# REVISION: 1
# TEST SUITE: None

kubectl get pods -n argocd
# NAME                                                READY   STATUS    RESTARTS   AGE
# argocd-application-controller-0                     1/1     Running   0          16m
# argocd-applicationset-controller-6bd8c747f7-8tkzl   1/1     Running   0          16m
# argocd-dex-server-6ddd49b7cf-f4dm9                  1/1     Running   0          16m
# argocd-notifications-controller-5d47c474f7-8wvkl    1/1     Running   0          16m
# argocd-redis-65f4cd4dcf-m2x8z                       1/1     Running   0          16m
# argocd-repo-server-6445f7ff79-qvdxr                 1/1     Running   0          16m
# argocd-server-5d7b7b58c-v72mt                       1/1     Running   0          74s

kubectl get secrets -n argocd
# NAME                           TYPE                 DATA   AGE
# argocd-initial-admin-secret    Opaque               1      4d9h
# ...

# get admin secret

kubectl get secrets argocd-initial-admin-secret -o yaml -n argocd
# apiVersion: v1
# data:
#   password: <encript_pwd>
# kind: Secret

echo "encript_pwd" | base64 -d
kubectl port-forward svc/agocd-server -n argocd 8080:80
```

## Prometheus

```sh
kubectl port-forward svc/kube-prometheus-stack-grafana -n argocd 3000:80 -n monitoring
```
