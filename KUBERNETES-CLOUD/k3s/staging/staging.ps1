# Local staging for the PROJECT SENTINEL Kubernetes block.
# Usage: .\staging.ps1 up | down
# Needs Docker Desktop (WSL2), k3d, kubectl and helm.
param([ValidateSet('up', 'down')][string]$Action = 'up')
$ErrorActionPreference = 'Stop'

function Invoke-Native {
    & $args[0] $args[1..($args.Count - 1)]
    if ($LASTEXITCODE -ne 0) { throw "Failed: $($args -join ' ')" }
}

$k8s = Resolve-Path "$PSScriptRoot\..\.."

if ($Action -eq 'down') {
    Invoke-Native k3d cluster delete sentinel
    return
}

# The audit policy must exist on the node before the API server starts.
$audit = (Resolve-Path "$k8s\k3s\audit-policy.yaml").Path
Invoke-Native k3d cluster create --config "$PSScriptRoot\k3d-staging.yaml" --volume "${audit}:/etc/rancher/k3s/audit.yaml@server:*"

# Grafana admin password: random, kept only in the cluster.
Invoke-Native kubectl create namespace monitoring
$password = -join ((48..57) + (65..90) + (97..122) | Get-Random -Count 24 | ForEach-Object { [char]$_ })
Invoke-Native kubectl -n monitoring create secret generic grafana-admin --from-literal=admin-user=admin "--from-literal=admin-password=$password"

Invoke-Native helm repo add argo https://argoproj.github.io/argo-helm --force-update
Invoke-Native helm upgrade --install argocd argo/argo-cd --version 10.20.12 -n argocd --create-namespace -f "$k8s\argocd\values.yaml" --wait
Invoke-Native kubectl apply -f "$k8s\argocd\root-dev.yaml"

Write-Host "`nStaging is up. Argo CD is now syncing every component (takes several minutes)."
Write-Host "Argo CD : kubectl -n argocd port-forward svc/argocd-server 8080:443  -> https://localhost:8080"
Write-Host "          user admin, password: kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}'  (base64)"
Write-Host "Juice Shop: kubectl -n apps port-forward svc/juice-shop 3001:80  -> http://localhost:3001"
Write-Host "Optional monitoring (~1.3 GB RAM more): kubectl apply -f `"$k8s\argocd\root-dev-observability.yaml`""
Write-Host "Grafana : kubectl -n monitoring port-forward svc/kube-prometheus-stack-grafana 3000:80  -> http://localhost:3000"
Write-Host "          user admin, password: $password"
