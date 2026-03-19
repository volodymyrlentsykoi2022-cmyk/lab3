
terraform {
  backend "s3" {

    bucket = "tf-state-lab3-lentsyk-volodymyr-9"
    # ЗАМІНІТЬ на ключ з Таблиці варіантів
    key          = "env/dev/var-09.tfstate"
    region       = "eu-central-1"
    encrypt      = true
    use_lockfile = true
  }
}
