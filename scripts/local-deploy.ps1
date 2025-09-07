kubectl apply -k deploy/overlays/local
kubectl -n hive-local get pods
Write-Host "Deployed. Open UI with: kubectl -n hive-local port-forward svc/ui-app 8080:80"