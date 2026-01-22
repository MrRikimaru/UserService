Write-Host "Cleaning up user service in namespace microservice-network..." -ForegroundColor Yellow

kubectl delete deployment user-service -n microservice-network --ignore-not-found
kubectl delete deployment user-postgres-db -n microservice-network --ignore-not-found
kubectl delete deployment user-redis -n microservice-network --ignore-not-found

kubectl delete service user-service -n microservice-network --ignore-not-found
kubectl delete service user-postgres-db -n microservice-network --ignore-not-found
kubectl delete service user-redis -n microservice-network --ignore-not-found

kubectl delete pvc user-postgres-pvc -n microservice-network --ignore-not-found

kubectl delete configmap user-service-config -n microservice-network --ignore-not-found

kubectl delete secret user-postgres-secret -n microservice-network --ignore-not-found
kubectl delete secret user-redis-secret -n microservice-network --ignore-not-found

Write-Host "Cleanup complete!" -ForegroundColor Green