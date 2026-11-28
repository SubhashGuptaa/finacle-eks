terraform {
  required_version = ">= 1.4.0"
}

resource "terraform_data" "finacle_ci_test" {
  input = {
    application = "FINACLE"
    environment = "DEV"
    purpose     = "Jenkins Terraform CI validation"
  }
}
