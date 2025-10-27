#!/bin/bash

set -e # Exit on error



cd ./CPS498-Interventive-Learning
echo "Switching to dev branch and pulling latest changes..."
git checkout dev
git pull origin dev

# Stop and restart Assessment Manager backend
cd ./backend/assessmentmanager
echo "Stopping existing Assessment Manager..."
pkill -f "gradlew bootRun --args='--spring.profiles.active=dev'" || true  # Gracefully handle no process found
sleep 2  # Wait for process termination
echo "Starting Assessment Manager..."
nohup ./gradlew bootRun --args='--spring.profiles.active=dev' > ../../../logAM.log 2>&1 &

# Stop and restart Utility Service backend
cd ../utility
echo "Stopping existing Utility Service..."
pkill -f "gradlew bootRun" || true
sleep 2
echo "Starting Utility Service..."
nohup ./gradlew bootRun > ../../../logDEV.log 2>&1 &

# Stop and restart Frontend
cd ../../frontend
echo "Stopping existing Frontend..."
pkill -f "npm run preview" || true
sleep 2
echo "Building Frontend..."
npm install
echo "Running npm Audit fix..."
npm audit fix || echo " Audit fix encountered issues but continuing..."
npm run build
echo "Starting Frontend..."
# Disabled the preview to run front end with nginx dist/
#nohup npm run preview > ../../../logFRONTEND.log 2>&1 &

echo "Deployment completed!"
