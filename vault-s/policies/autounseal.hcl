path "transit/encrypt/autounseal" {
  capabilities = ["update"]
}

path "transit/decrypt/autounseal" {
  capabilities = ["update"]
}

# The cluster nodes renew this periodic token themselves, which needs these two
# paths. The token also carries Vault's default policy, which grants them too;
# stating them here keeps renewal working if the token is ever created with
# -no-default-policy. A token still dies if nothing renews it for a whole
# period (30 days), for example while the lab is switched off.
path "auth/token/lookup-self" {
  capabilities = ["read"]
}

path "auth/token/renew-self" {
  capabilities = ["update"]
}
