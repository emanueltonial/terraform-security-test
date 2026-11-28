data "aws_caller_identity" "current" {}

data "aws_iam_policy_document" "kms_main" {
  #checkov:skip=CKV_AWS_109:Key policy padrao da AWS (root com kms:*), delega o controle as policies IAM
  #checkov:skip=CKV_AWS_111:Mesmo motivo do CKV_AWS_109
  #checkov:skip=CKV_AWS_356:Em key policy, Resource "*" significa a propria chave
  statement {
    sid       = "AccountAdmin"
    actions   = ["kms:*"]
    resources = ["*"]

    principals {
      type        = "AWS"
      identifiers = ["arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"]
    }
  }
}

resource "aws_kms_key" "main" {
  description             = "CMK do bucket principal (s3-hardened)"
  enable_key_rotation     = true
  deletion_window_in_days = 7
  policy                  = data.aws_iam_policy_document.kms_main.json
}

resource "aws_kms_alias" "main" {
  name          = "alias/test-s3-hardened-main"
  target_key_id = aws_kms_key.main.key_id
}

# chave da replica, CMK eh regional
resource "aws_kms_key" "replica" {
  provider                = aws.replica
  description             = "CMK do bucket replica (s3-hardened)"
  enable_key_rotation     = true
  deletion_window_in_days = 7
  policy                  = data.aws_iam_policy_document.kms_main.json
}

resource "aws_kms_alias" "replica" {
  provider      = aws.replica
  name          = "alias/test-s3-hardened-replica"
  target_key_id = aws_kms_key.replica.key_id
}
