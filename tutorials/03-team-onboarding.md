# Tutorial 3: Onboarding Teams

This tutorial shows how to create isolated environments for teams using our standard Terraform module.

## 1. Navigate to Team Directory
For Team A:
```bash
cd terraform/environments/team-a
```

## 2. Provision Team Environment
```bash
terraform init
terraform apply -auto-approve
```

## 3. Verify Isolation
Check the created namespace and quotas:
```bash
kubectl describe resourcequota -n team-a
```
You should see the limits defined in variables (e.g., CPU, Memory, Pods).

## 4. Permissions (RBAC)
A ServiceAccount `team-a-sa` and RoleBinding have been created.
To test acting as this team, you can generate a kubeconfig or impersonate via kubectl (if you are admin):

```bash
kubectl get pods -n team-a --as=system:serviceaccount:team-a:team-a-sa
```

## 5. Running a Spark Job (Example)
To run a Spark job in the team namespace, you would submit a `SparkApplication` YAML resource to the `team-a` namespace. The Spark Operator (installed in the core platform) detects this CRD and launches the drivers/executors in `team-a`.

Example yaml (`spark-pi.yaml`):
```yaml
apiVersion: "sparkoperator.k8s.io/v1beta2"
kind: SparkApplication
metadata:
  name: spark-pi
  namespace: team-a
spec:
  type: Scala
  mode: cluster
  image: "gcr.io/spark-operator/spark:v3.1.1"
  mainClass: org.apache.spark.examples.SparkPi
  mainApplicationFile: "local:///opt/spark/examples/jars/spark-examples_2.12-3.1.1.jar"
  sparkVersion: "3.1.1"
  restartPolicy:
    type: Never
  driver:
    cores: 1
    coreLimit: "1200m"
    labels:
      version: 3.1.1
    serviceAccount: team-a-sa
  executor:
    cores: 1
    instances: 1
    memory: "512m"
    labels:
      version: 3.1.1
```
Apply it:
```bash
kubectl apply -f spark-pi.yaml
```
