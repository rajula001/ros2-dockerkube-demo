# ROS 2 in Kubernetes: localhost demo

Two containers (publisher & subscriber) in a single Kubernetes Pod.
They communicate over `localhost` because containers in a Pod share the same
network namespace. Uses ROS 2 Jazzy and CycloneDDS.

## Files
- `Dockerfile` – builds image with demo nodes and CycloneDDS RMW
- `ros2-pod.yaml` – Pod with two containers: talker + listener

## Quick start
docker build -t ros2-demo:jazzy .
kind load docker-image ros2-demo:jazzy --name ros2
kubectl apply -f ros2-pod.yaml
kubectl logs ros2-localhost-demo -c listener | head
