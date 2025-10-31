# Guia do Comando Test Data

O comando `ttr test-data` fornece ferramentas abrangentes de validação de dados para entidades do TaskTaskRevolution. Este comando ajuda desenvolvedores e engenheiros de QA a validar integridade de dados, identificar problemas e gerar relatórios detalhados de validação.

## Visão Geral

O sistema de validação de dados de teste verifica:
- **Integridade de dados** - Campos obrigatórios ausentes, referências inválidas
- **Consistência de referências** - Mapeamentos código-para-ID, relacionamentos de chave estrangeira
- **Regras de negócio** - Intervalos de datas, alocações de recursos, dependências
- **Conformidade com schema** - Estrutura YAML, tipos de campo, formatos

## Sintaxe do Comando

```bash
ttr test-data <subcomando> [opções]
```

## Subcomandos Disponíveis

### Executar Validação

Executar validação de dados para entidades.

```bash
ttr test-data run [opções]
```

**Opções:**

| Opção | Descrição | Padrão |
|-------|-----------|--------|
| `-e, --entity <tipo>` | Tipo de entidade (company, project, task, resource, all) | `all` |
| `--format <formato>` | Formato de saída (json, html, csv) | `json` |
| `-o, --output <caminho>` | Caminho do arquivo de saída | `./validation-results.json` |
| `-v, --verbose` | Saída verbosa | `false` |
| `--report` | Gerar relatório detalhado | `false` |
| `--include-warnings` | Incluir avisos na saída | `false` |
| `--strict` | Falhar em erros de validação | `false` |

**Exemplos:**

```bash
# Validar todas as entidades
ttr test-data run

# Validar apenas projetos
ttr test-data run --entity project

# Validar com saída verbosa
ttr test-data run --entity task --verbose

# Validar e gerar relatório HTML
ttr test-data run --format html --output validation.html --report

# Validar com modo estrito (falha em erros)
ttr test-data run --strict
```

### Gerar Relatório

Gerar um relatório de validação a partir de resultados anteriores.

```bash
ttr test-data report [opções]
```

**Opções:**

| Opção | Descrição | Padrão |
|-------|-----------|--------|
| `-i, --input <caminho>` | Arquivo de entrada com resultados de validação | `./validation-results.json` |
| `-o, --output <caminho>` | Arquivo de saída para relatório | `./data-validation-report.html` |
| `--format <formato>` | Formato do relatório (html, json, csv) | `html` |
| `--detailed` | Incluir resultados detalhados de validação | `false` |

**Exemplos:**

```bash
# Gerar relatório HTML
ttr test-data report --input validation-results.json --output report.html

# Gerar relatório CSV
ttr test-data report --format csv --output report.csv

# Gerar relatório HTML detalhado
ttr test-data report --detailed --output detailed-report.html
```

### Validar Entidade Específica

Validar uma entidade específica por ID ou código.

```bash
ttr test-data validate [opções]
```

**Opções:**

| Opção | Descrição | Padrão |
|-------|-----------|--------|
| `-e, --entity <tipo>` | Tipo de entidade (obrigatório) | - |
| `-i, --id <id>` | ID ou código da entidade | - |
| `--format <formato>` | Formato de saída (json, html, csv) | `json` |
| `-o, --output <caminho>` | Caminho do arquivo de saída | `./entity-validation.json` |
| `-v, --verbose` | Saída verbosa | `false` |

**Exemplos:**

```bash
# Validar um projeto específico
ttr test-data validate --entity project --id PROJ-001

# Validar uma tarefa específica
ttr test-data validate --entity task --id TASK-123 --verbose

# Validar todas as tarefas em um projeto (sem ID especificado)
ttr test-data validate --entity task
```

## Verificações de Validação

### Validação de Empresa

- Campos obrigatórios (name, code)
- Unicidade do código da empresa
- Estrutura de metadados válida
- Validação de configurações de orçamento

### Validação de Projeto

- Campos obrigatórios (name, code, dates)
- Unicidade do código do projeto dentro da empresa
- Intervalos de datas válidos (start < end)
- Referência da empresa existe
- Validação de orçamento
- Consistência de alocação de recursos

### Validação de Tarefa

- Campos obrigatórios (name, code, dates)
- Unicidade do código da tarefa dentro do projeto
- Intervalos de datas válidos
- Referência do projeto existe
- Validação de atribuição de recursos
- Consistência de dependências
- Transições de status

### Validação de Recurso

- Campos obrigatórios (name, code, email)
- Unicidade do código do recurso
- Formato de email válido
- Timezone válido
- Validação de horas de trabalho
- Consistência de capacidade e alocação
- Validação de referência da empresa

## Formatos de Saída

### Formato JSON

JSON estruturado com resumo e resultados detalhados:

```json
{
  "summary": {
    "total_entities": 100,
    "valid_entities": 95,
    "invalid_entities": 5,
    "entities_with_errors": 5,
    "entities_with_warnings": 10,
    "total_errors": 12,
    "total_warnings": 15,
    "success_rate": 95.0
  },
  "results": [
    {
      "entity_type": "Project",
      "entity_id": "PROJ-001",
      "errors": [
        {
          "field": "end_date",
          "expected": "date after start_date",
          "actual": "2024-01-01",
          "message": "Project end date must be after start date"
        }
      ],
      "warnings": []
    }
  ]
}
```

### Formato HTML

Relatório HTML visual com:
- Dashboard de estatísticas resumidas
- Resultados codificados por cores (verde=válido, vermelho=inválido, amarelo=avisos)
- Detalhes de erro expansíveis
- Capacidades de busca e filtro

### Formato CSV

CSV tabular com colunas:
- Entity Type
- Entity ID
- Status (Valid/Invalid)
- Error Count
- Warning Count
- Error Details
- Warning Details

## Casos de Uso

### Integração CI/CD

```bash
#!/bin/bash
# validate-in-ci.sh

echo "Running data validation..."

# Executar validação com modo estrito
if ! ttr test-data run --entity all --strict --output validation.json; then
  echo "❌ Validation failed"
  ttr test-data report --input validation.json --output validation-report.html
  exit 1
fi

echo "✅ All validations passed"
```

### Validação Pré-Implantação

```bash
# Validar todas as entidades antes da implantação
ttr test-data run --entity all \
  --format html \
  --output pre-deployment-validation.html \
  --report \
  --include-warnings

# Verificar código de saída
if [ $? -eq 0 ]; then
  echo "✅ Ready for deployment"
else
  echo "❌ Validation errors found"
fi
```

### Troubleshooting de Problemas Específicos

```bash
# Validar uma entidade problemática específica
ttr test-data validate \
  --entity project \
  --id PROJ-001 \
  --verbose \
  --format html \
  --output issue-report.html
```

### Verificações Regulares de Saúde

```bash
# Verificação de validação diária
ttr test-data run \
  --entity all \
  --format json \
  --output daily-validation-$(date +%Y%m%d).json \
  --include-warnings

# Gerar relatório de tendência
ttr test-data report \
  --input daily-validation-$(date +%Y%m%d).json \
  --format html \
  --output daily-report.html
```

## Entendendo os Resultados

### Estatísticas Resumidas

- **Total Entities**: Número de entidades validadas
- **Valid Entities**: Entidades sem erros
- **Invalid Entities**: Entidades com pelo menos um erro
- **Entities with Warnings**: Entidades com avisos mas sem erros
- **Total Errors**: Contagem de todas as mensagens de erro
- **Total Warnings**: Contagem de todas as mensagens de aviso
- **Success Rate**: Porcentagem de entidades válidas

### Tipos de Erro

1. **Required Field Missing**: Um campo obrigatório está ausente
2. **Invalid Reference**: Referência a entidade inexistente
3. **Invalid Format**: Valor não corresponde ao formato esperado
4. **Business Rule Violation**: Viola lógica de negócio (ex: intervalos de datas)
5. **Schema Violation**: Estrutura não corresponde ao schema

### Tipos de Aviso

1. **Deprecated Field**: Campo está depreciado mas ainda válido
2. **Optional Best Practice**: Campo opcional mas recomendado ausente
3. **Performance Warning**: Configuração que pode impactar desempenho

## Melhores Práticas

1. **Execute validação regularmente** - Agende execuções de validação diárias/semanais
2. **Use modo estrito em CI/CD** - Falhe builds em erros de validação
3. **Inclua avisos** - Revise avisos mesmo se não bloqueantes
4. **Salve resultados** - Mantenha histórico de validação para tendências
5. **Valide antes de mudanças** - Execute validação antes de atualizações maiores
6. **Use validação de entidade específica** - Valide entidades específicas durante troubleshooting

## Exemplos de Integração

### GitHub Actions

```yaml
name: Data Validation

on: [push, pull_request]

jobs:
  validate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions-rs/toolchain@v1
        with:
          toolchain: stable
      - name: Install TTR
        run: cargo install --path .
      - name: Run Validation
        run: |
          ttr test-data run --strict --entity all
        continue-on-error: false
```

### Pre-commit Hook

```bash
#!/bin/bash
# .git/hooks/pre-commit

echo "Running data validation..."

ttr test-data run --entity all --strict --output /tmp/validation.json

if [ $? -ne 0 ]; then
  echo "❌ Validation failed. Fix errors before committing."
  ttr test-data report --input /tmp/validation.json --format html --output /tmp/validation.html
  echo "Report saved to /tmp/validation.html"
  exit 1
fi

echo "✅ Validation passed"
exit 0
```

## Documentação Relacionada

- [Guia de Testes](./testing-guide.md) - Informações gerais de testes
- [Comando Validate](Referencia-CLI-PT#validate) - Comando validate da CLI
- [Guia de Troubleshooting](./troubleshooting-guide.md) - Problemas comuns e soluções

## Troubleshooting

### Validação Demora Muito

Se a validação estiver lenta:

```bash
# Validar tipos de entidade específicos ao invés de todos
ttr test-data run --entity project

# Usar formato JSON (mais rápido que HTML)
ttr test-data run --format json
```

### Muitos Erros

Se você ver muitos erros:

1. Comece com um tipo de entidade específico:
   ```bash
   ttr test-data run --entity company --verbose
   ```

2. Corrija um tipo por vez
3. Use modo estrito para evitar commit de dados inválidos

### Falsos Positivos

Se a validação reportar erros falsos:

1. Verifique os detalhes da mensagem de erro
2. Verifique se as referências de entidade existem
3. Verifique formatos e intervalos de datas
4. Revise regras de negócio na documentação

---

**Versão:** v0.7.0  
**Última Atualização:** 2025-01-31  
**Público-Alvo:** Desenvolvedores, Engenheiros de QA, DevOps

