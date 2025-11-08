@echo off
echo ========================================
echo Car Rental Management System Deployment
echo ========================================
echo.

echo Step 1: Building Docker Images...
call build-images.bat

echo.
echo Step 2: Running Ansible Playbook...
cd 5us7tyyx\ansible
ansible-playbook playbook.yaml -i inventory
cd ..\..

echo.
echo ========================================
echo Deployment Complete!
echo ========================================
echo.
echo Access your application at:
echo Frontend: http://localhost:30082/ecommerce/
echo Backend:  http://localhost:30083/back1/
echo.
pause