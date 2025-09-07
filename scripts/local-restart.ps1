param([string[]]$Deployments = @("auth-svc","ui-app"))
foreach ($d in $Deployments) {
    kubectl -n hive-local rollout restart deploy/$d
    kubectl -n hive-local rollout status  deploy/$d
}