Write-Host "1. Creating namespace..." -ForegroundColor Green
kubectl apply -f namespace.yaml

Write-Host "2. Creating secrets..." -ForegroundColor Green
kubectl apply -f user-service-secrets.yaml

Write-Host "3. Creating storage..." -ForegroundColor Green
kubectl apply -f user-postgres-pvc.yaml

Write-Host "4. Creating databases..." -ForegroundColor Green
kubectl apply -f user-postgres-deployment.yaml
kubectl apply -f user-redis-deployment.yaml

Write-Host "5. Waiting for databases to be ready..." -ForegroundColor Yellow
kubectl wait --namespace=microservice-network --for=condition=ready pod -l app=user-postgres-db --timeout=180s
kubectl wait --namespace=microservice-network --for=condition=ready pod -l app=user-redis --timeout=120s

Write-Host "6. Creating configmap..." -ForegroundColor Green
kubectl apply -f user-configmap.yaml

Write-Host "7. Waiting 30 seconds for database initialization..." -ForegroundColor Yellow
Start-Sleep -Seconds 30

Write-Host "8. Deploying user service..." -ForegroundColor Green
kubectl apply -f user-service-deployment.yaml

Write-Host "9. Waiting for user service to be ready..." -ForegroundColor Yellow
Start-Sleep -Seconds 10
kubectl wait --namespace=microservice-network --for=condition=ready pod -l app=user-service --timeout=300s

Write-Host "DEPLOYMENT COMPLETE!" -ForegroundColor Green
Write-Host "To access the service:" -ForegroundColor Yellow
Write-Host "  Use port-forward: kubectl port-forward svc/user-service 8082:8082 -n microservice-network" -ForegroundColor Cyan
Write-Host "  Then access via: http://localhost:8082" -ForegroundColor Cyan