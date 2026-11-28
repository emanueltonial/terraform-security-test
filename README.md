# terraform-security-test

Validação experimental do artigo "Análise de Vulnerabilidades em Configurações
Padrão de Serviços em Provedores de Computação em Nuvem" (SBRC 2026), na AWS.

## Cenários

| Serviço | default | hardened |
| --- | --- | --- |
| S3 | `aws/s3/default` | `aws/s3/hardened` |
| RDS | `aws/rds/default` | `aws/rds/hardened` |

## Método

1. Checkov estático em cada cenário
2. `apply` em us-east-1, coleta do estado real e `destroy` logo apos.
3. Comparação: falha do Checkov vs estado em runtime

## Versões

Ver [docs/versoes.md](docs/versoes.md).

## Resultados

_A preencher._
