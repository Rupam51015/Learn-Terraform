resource "aws_secretsmanager_secret" "datacenter-secret" {
    name = "datacenter-secret"
}
resource "aws_secretsmanager_secret_version" "datacenter-secret" {
    secret_id = aws_secretsmanager_secret.datacenter-secret.id
    secret_string = jsonencode({
        username = "admin"
        password = "Namin123"
    })
}