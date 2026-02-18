set -e

NAME="node-api"
USERNAME="krobertmarcell"
IMAGE="$USERNAME/kubernetes-api:latest"

echo "Building Docker image..."
docker build -t $IMAGE .

echo "Pushing Docker image..."
docker push $IMAGE

echo "Deploying to Kubernetes..."
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "Getting pods..."
kubectl get pods

echo "Getting services..."
kubectl get services 
kubectl get services $NAME

echo "Done!"
