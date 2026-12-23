resource "null_resource" "backup_and_delete_s3_bucket" {
  provisioner "local-exec" {
    interpreter = ["/bin/bash", "-c"]
    command     = <<-EOT
      set -euo pipefail
      mkdir -p /opt/s3-backup
      aws s3 sync s3://xfusion-bck-376066049 /opt/s3-backup/
      aws s3 rb s3://xfusion-bck-376066049 --force
    EOT
  }
}
