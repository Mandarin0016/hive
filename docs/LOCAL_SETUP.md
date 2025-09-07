# Hive – Local Infrastructure Load Guide 🐝

This guide explains how to run Hive locally on **Minikube** with Kubernetes.  
It’s designed as a quick reference for new joiners.

---

## Prerequisites

- [Docker Desktop](https://www.docker.com/products/docker-desktop/)
- [Minikube](https://minikube.sigs.k8s.io/docs/start/)
- [kubectl](https://kubernetes.io/docs/tasks/tools/)
- [Gradle](https://gradle.org/install/) (or use the included Gradle wrapper `./gradlew`)
- PowerShell (on Windows) or bash (on Linux/Mac)

---

## First-time setup

Start Minikube (Docker driver recommended):
```powershell
minikube start --driver=docker
minikube addons enable ingress
```

## Running the app locally

### 1. First run

**Build the images and deploy to the cluster:**

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\local-build.ps1
powershell -ExecutionPolicy Bypass -File .\scripts\local-deploy.ps1
```

### 2. After code or env changes

**Rebuild and restart deployments:**

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\local-build.ps1
powershell -ExecutionPolicy Bypass -File .\scripts\local-restart.ps1
```

## Port forwarding

**App**

```powershell
kubectl -n hive-local port-forward svc/ui-app 8080:80
```
→ http://localhost:8080

**Database (if you need to connect locally)**
```powershell
kubectl -n hive-local port-forward svc/mysql 3306:3306
# Connect: host=localhost, port=3306, user=root, pass=rootpassword
```

## Useful commands

#### Check cluster resources:

```powershell
kubectl -n hive-local get pods
kubectl -n hive-local get svc
kubectl -n hive-local get deployments
```
#### Tail logs:
```powershell
kubectl -n hive-local logs deploy/ui-app -f
kubectl -n hive-local logs deploy/auth-svc -f
```

#### Restart deployments:
```powershell
kubectl -n hive-local rollout restart deploy/ui-app
kubectl -n hive-local rollout restart deploy/auth-svc
```

#### Cleanup & lifecycle
Delete local deployment:
```powershell
kubectl delete -k deploy/overlays/local
```

Stop / start Minikube VM:
```powershell
minikube stop
minikube start
```

Recreate cluster from scratch:
```powershell
minikube delete
minikube start --driver=docker
```

_**Note:** After a minikube delete, the cluster gets a new IP._
_If you ever add an Ingress with a fixed host mapping, you may need to update your hosts file or use the new IP._