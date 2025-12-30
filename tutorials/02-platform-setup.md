# Tutorial 2: Provisioning the Core Platform

This tutorial guides you through setting up the core Airflow and Spark platform.

## 1. Navigate to the Environment Directory
```bash
cd terraform/environments/local-platform
```

## 2. Initialize Terraform
This downloads the necessary providers (Helm, Kubernetes).
```bash
terraform init
```

## 3. Plan the Deployment
See what Terraform will create.
```bash
terraform plan
```
You should see plans to install `helm_release.airflow` and `helm_release.spark_operator`.

## 4. Apply the Configuration
Provision the platform.
```bash
terraform apply
```
Type `yes` when prompted.

## 5. Verify Installation
Check if pods are running:
```bash
kubectl get pods -n airflow
kubectl get pods -n spark-operator
```
It may take a few minutes for images to pull and start.

## 6. Access Airflow
Forward the port to access the UI:
```bash
kubectl port-forward svc/airflow-webserver 8080:8080 -n airflow
```
Open [http://localhost:8080](http://localhost:8080).
Default credentials are usually `admin`/`admin` (check the chart documentation or values if changed).
