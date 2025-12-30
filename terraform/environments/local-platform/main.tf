module "airflow" {
  source = "../../modules/airflow-platform"

  release_name = "airflow"
  namespace    = "airflow"
  # version and other vars can be default or overridden here
}

module "spark" {
  source = "../../modules/spark-platform"

  release_name = "spark-operator"
  namespace    = "spark-operator"
}
