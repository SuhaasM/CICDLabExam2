@echo off
echo Building Car Rental Application Docker Images...
echo.

echo Building Backend Image...
cd muxrrkfk\carrental-backend
docker build -f Dockerfile.backend -t carrental-backend:latest .
cd ..\..

echo.
echo Building Frontend Image...
cd muxrrkfk\carrental-frontend
docker build -f Dockerfile.frontend -t carrental-frontend:latest .
cd ..\..

echo.
echo Docker images built successfully!
echo Backend: carrental-backend:latest
echo Frontend: carrental-frontend:latest
echo.
echo You can now run the Ansible playbook to deploy to Kubernetes.