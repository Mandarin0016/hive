./gradlew :auth-svc:bootJar :ui-app:bootJar

docker image rm -f hive/auth-svc:local 2>$null
docker image rm -f hive/ui-app:local   2>$null

docker build --pull -t hive/auth-svc:local ./auth-svc
docker build --pull -t hive/ui-app:local   ./ui-app

minikube image rm hive/auth-svc:local 2>$null
minikube image rm hive/ui-app:local   2>$null

minikube image load hive/auth-svc:local
minikube image load hive/ui-app:local

Write-Host "Images built & loaded. Now run: scripts/local-restart.ps1"