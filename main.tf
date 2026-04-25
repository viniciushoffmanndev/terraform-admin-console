provider "googleworkspace" {
  credentials             = file("serviceaccount.json")
  customer_id             = "C01n57l2f"
  impersonated_user_email = "viniciuspais@viniciuspais.com.br"

  oauth_scopes = [
    "https://www.googleapis.com/auth/admin.directory.user",
    "https://www.googleapis.com/auth/admin.directory.group",
    "https://www.googleapis.com/auth/admin.directory.group.member",
    "https://www.googleapis.com/auth/cloud-platform"
  ]
}

resource "googleworkspace_group" "devops" {
  email       = "devops@viniciuspais.com.br"
  name        = "Devops"
  description = "Devops Group"

  aliases = ["dev-ops@viniciuspais.com.br"]

  timeouts {
    create = "1m"
    update = "1m"
  }
}

resource "googleworkspace_user" "paula" {
  primary_email = "paula@viniciuspais.com.br"

  # Defina uma senha temporária forte
  password = "SenhaTemporaria123!"

  # Força o usuário a trocar no primeiro acesso, 
  # garantindo que você não precise gerenciar a hash.
  change_password_at_next_login = true

  name {
    family_name = "Paula"
    given_name  = "Pais"
  }
}

resource "googleworkspace_group_member" "manager" {
  group_id = googleworkspace_group.devops.id
  email    = googleworkspace_user.paula.primary_email

  role = "MANAGER"
}
