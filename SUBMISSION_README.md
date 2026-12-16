# TaskFlow lab submission

## Results

The final strict run recorded 37 PASS, 0 FAIL and 1 SKIP (97/100). See report.json, junit.xml and verification-logs/all.log. Lab 1 passed 9/9 checks, Lab 2 5/5, Lab 3 5/6, Lab 4 7/7, Lab 5 6/6 and Lab 6 5/5.

Terraform's live drift test was skipped because the lab resources had been destroyed. A live plan before destruction returned no changes. terraform/destroy.log records teardown. The Terraform example provisions a local Nginx container and network.

## Local setup and verification

Copy .env.example to .env and replace the example database password and JWT secret with fresh values. Keep DATABASE_URL consistent with the database password. Copy verify.env.example to verify.env and fill in the actual VM IP, SSH user and absolute key path. The key and .env are excluded from this submission.

Start the application with docker compose up -d --build. The application is at http://127.0.0.1. Start monitoring with docker compose -f docker-compose.monitoring.yml up -d. Grafana is at http://127.0.0.1:3002 and Prometheus at http://127.0.0.1:9090.

For Kubernetes, load the versioned images into the local cluster and create the taskflow-config Secret and taskflow-init ConfigMap from the local environment and backend/db/init.sql before applying k8s/. The frontend uses the backend Service. The Helm chart expects that Service in the default namespace.

The VM deployment used a dedicated Multipass Ubuntu VM and a local registry. vm-setup.sh contains the VM setup commands for the original lab network. Adjust the registry address for your own host. The registry uses HTTP on the isolated lab network. Review security settings before running it.

Run bash verify.sh -c verify.env --suite lab1 -v and repeat for lab2 through lab6. For the full run use bash verify.sh -c verify.env --suite all --allow-destructive --strict --json report.json --junit junit.xml. This includes a disposable Pod replacement and Helm lifecycle tests.

Screenshots are actual full-desktop captures in screenshots/. Grafana's error-rate panel can show no data until an HTTP 5xx series exists. The alert screenshot records a firing BackendDown alert during the brief incident. The backend was restored afterward.

## Running services

Docker Compose application and monitoring containers, the local registry, Minikube profile ssed-lab and Multipass instance ssed-taskflow-lab were left running for inspection. The Helm release was uninstalled and Terraform resources destroyed. Stop these dedicated lab resources when finished. Preserve any data you need before removing volumes or the VM.
