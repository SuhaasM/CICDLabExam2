# Car Rental Management System - Kubernetes Deployment

## Overview
This is a simple, beginner-friendly deployment of the Car Rental Management System on Kubernetes using Ansible.

## Prerequisites
- Docker Desktop
- Minikube
- Ansible
- kubectl

## Quick Start

### Option 1: Automated Deployment (Recommended)
1. Open Command Prompt as Administrator
2. Run: `deploy.bat`
3. Wait for deployment to complete
4. Access the application:
   - Frontend: http://localhost:30082/ecommerce/
   - Backend: http://localhost:30083/back1/

### Option 2: Manual Steps
1. Build Docker Images:
   ```
   build-images.bat
   ```

2. Run Ansible Playbook:
   ```
   cd 5us7tyyx\ansible
   ansible-playbook playbook.yaml -i inventory
   ```

## Application Components
- **Frontend**: React.js application served by Tomcat
- **Backend**: Spring Boot application with MySQL database
- **Database**: MySQL 8.0 for data persistence

## Services
- MySQL: ClusterIP (internal only)
- Backend: NodePort (30083)
- Frontend: NodePort (30082)

## Troubleshooting
- Check pod status: `kubectl get pods`
- View logs: `kubectl logs <pod-name>`
- Check services: `kubectl get svc`