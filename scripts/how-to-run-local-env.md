Before running the cluster: 

Open Notepad as an administrator.
Navigate to C:\Windows\System32\Drivers\etc and open the hosts file.
Add a new line with the minikube IP address followed by the hostname hive.local
Save and close the file.
How to get minikube ip address -> in terminal execute minikube ip
**Important:** Sometimes this file doesn't allow to be eddited, so you may simply open it, add the new line, then save it as hosts2, delete hosts, and then rename hosts2 -> hosts. Make sure to NOT leave the file with extention .txt  

Run:
minikube start --driver=docker
minikube addons enable ingress

In the Windows terminal:

# For first time
powershell -ExecutionPolicy Bypass -File .\scripts\local-build.ps1
powershell -ExecutionPolicy Bypass -File .\scripts\local-deploy.ps1

# after code/env changes
powershell -ExecutionPolicy Bypass -File .\scripts\local-build.ps1
powershell -ExecutionPolicy Bypass -File .\scripts\local-restart.ps1

# Check the cluster and pods inside
kubectl -n hive-local get pods

# Kill the cluster + cleanup
kubectl delete -k deploy/overlays/local

# Stop/Start minikube
minikube stop / start
If you minikube delete and then minikube start (a brand new cluster), the IP might change.
