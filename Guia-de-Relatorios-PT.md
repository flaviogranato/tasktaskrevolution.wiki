# Guia de Relatórios

Este guia explica como gerar relatórios abrangentes usando o comando `ttr report` no TaskTaskRevolution.

> **Documentação Relacionada:**
> - [Sistema de Consultas](./query-system.md) - Consultando entidades com filtros
> - [Sistema de Busca](./search-system.md) - Capacidades de busca full-text
> - [Guia CPM](./cpm.md) - Cálculos do Método do Caminho Crítico

## Visão Geral

O Sistema de Relatórios no TaskTaskRevolution permite gerar relatórios detalhados sobre seus projetos, tarefas, recursos e empresas. Os relatórios podem ser exportados em múltiplos formatos (JSON, CSV, YAML, PDF) e incluem filtragem avançada, agrupamento, ordenação e estatísticas resumidas.

## Uso Básico

### Gerar um Relatório Simples

```bash
# Gerar relatório de tarefas em formato JSON
ttr report generate --type task --format json

# Gerar relatório de projetos em formato CSV
ttr report generate --type project --format csv --output projects.csv

# Gerar relatório de recursos em formato YAML
ttr report generate --type resource --format yaml --output resources.yaml
```

## Tipos de Relatórios

O comando report suporta quatro tipos principais de relatórios:

### 1. Relatórios de Tarefas
Gerar relatórios sobre tarefas em seu workspace:

```bash
# Relatório básico de tarefas
ttr report generate --type task

# Relatório de tarefas com estatísticas resumidas
ttr report generate --type task --summary

# Relatório de tarefas filtrado por projeto
ttr report generate --type task --project WEB-APP --format csv --output tasks.csv
```

### 2. Relatórios de Projetos
Gerar relatórios sobre projetos:

```bash
# Relatório básico de projetos
ttr report generate --type project

# Relatório de projetos filtrado por empresa
ttr report generate --type project --company TECH-001 --format json
```

### 3. Relatórios de Recursos
Gerar relatórios sobre recursos:

```bash
# Relatório básico de recursos
ttr report generate --type resource

# Relatório de recursos filtrado por empresa
ttr report generate --type resource --company TECH-001 --format csv
```

### 4. Relatórios de Empresas
Gerar relatórios sobre empresas:

```bash
# Relatório básico de empresas
ttr report generate --type company

# Relatório de empresas com resumo
ttr report generate --type company --summary --format json
```

## Formatos de Saída

Relatórios podem ser gerados em quatro formatos diferentes:

### Formato JSON (Padrão)
```bash
ttr report generate --type task --format json --output tasks.json
```

### Formato CSV
```bash
ttr report generate --type task --format csv --output tasks.csv
```

### Formato YAML
```bash
ttr report generate --type task --format yaml --output tasks.yaml
```

### Formato PDF
```bash
ttr report generate --type task --format pdf --output tasks.pdf
```

## Filtragem

### Filtros Simples

Use a opção `--filter` para filtrar relatórios por valores de campos:

```bash
# Filtrar tarefas por status
ttr report generate --type task --filter "status:Planned"

# Filtrar por múltiplos campos
ttr report generate --type task --filter "status:InProgress" --filter "priority:High"
```

### Operadores de Filtro

O sistema de filtros suporta vários operadores:

- **Igual** (`:` ou `=`): Correspondência exata
- **Diferente** (`!` ou `!=`): Excluir correspondências
- **Maior Que** (`>`): Comparação numérica/data
- **Menor Que** (`<`): Comparação numérica/data
- **Maior ou Igual** (`>=`): Comparação numérica/data
- **Menor ou Igual** (`<=`): Comparação numérica/data
- **Contém** (`~`): Correspondência de substring

```bash
# Tarefas com prioridade maior ou igual a 5
ttr report generate --type task --filter "priority:>=5"

# Tarefas contendo "login" no nome
ttr report generate --type task --filter "name:~login"

# Tarefas não no status "Completed"
ttr report generate --type task --filter "status:!=Completed"
```

### Filtros de Contexto

Use flags específicas para cenários de filtragem comuns:

```bash
# Filtrar por projeto
ttr report generate --type task --project WEB-APP

# Filtrar por empresa
ttr report generate --type task --company TECH-001 --project WEB-APP

# Filtrar por recurso
ttr report generate --type task --resource DEV-001
```

## Agrupamento

Agrupar relatórios por campos específicos:

```bash
# Agrupar tarefas por status
ttr report generate --type task --group-by status

# Agrupar projetos por empresa
ttr report generate --type project --group-by company_code
```

## Ordenação

Ordenar relatórios por campos em ordem ascendente ou descendente:

```bash
# Ordenar tarefas por data de início (ascendente)
ttr report generate --type task --sort-by start_date --sort-order ascending

# Ordenar tarefas por prioridade (descendente)
ttr report generate --type task --sort-by priority --sort-order descending
```

## Estatísticas Resumidas

Incluir estatísticas resumidas em seus relatórios:

```bash
# Gerar relatório com resumo
ttr report generate --type task --summary

# A saída do relatório inclui:
# - Contagem total
# - Estatísticas de campos (contagem, contagem única, min, max, média)
```

## Usando Templates

Aplicar templates customizados para formatar seus relatórios:

```bash
# Gerar relatório usando template customizado
ttr report generate --type task --template "custom-template" --format json
```

## Exemplos Avançados

### Relatório Abrangente de Tarefas

```bash
# Gerar relatório abrangente de tarefas com:
# - Filtro por projeto e status
# - Agrupamento por prioridade
# - Ordenação por data de início
# - Incluir resumo
# - Exportar para CSV
ttr report generate \
  --type task \
  --project WEB-APP \
  --filter "status:InProgress" \
  --group-by priority \
  --sort-by start_date \
  --sort-order ascending \
  --summary \
  --format csv \
  --output task-report.csv
```

### Relatório de Status de Projetos

```bash
# Gerar relatório de projetos para uma empresa específica
ttr report generate \
  --type project \
  --company TECH-001 \
  --filter "status:!=Cancelled" \
  --sort-by start_date \
  --summary \
  --format json \
  --output active-projects.json
```

### Relatório de Utilização de Recursos

```bash
# Gerar relatório de recursos agrupado por tipo
ttr report generate \
  --type resource \
  --company TECH-001 \
  --group-by resource_type \
  --summary \
  --format csv \
  --output resource-utilization.csv
```

## Saída do Relatório

### Saída no Console

Quando nenhum arquivo de saída é especificado, os relatórios são impressos no console:

```
Report generated successfully!
Title: Task Report
Generated at: 2024-01-15 14:30:00
Total records: 42
Execution time: 125ms

Summary:
  Total count: 42
  status: 42 records, 3 unique
  priority: 42 records, 5 unique
```

### Saída para Arquivo

Ao usar `--output`, os relatórios são salvos no arquivo especificado:

```bash
ttr report generate --type task --format json --output report.json
```

## Integração com Outros Comandos

### Usando com Query

Relatórios complementam o sistema de consultas para extração complexa de dados:

```bash
# Usar query para filtragem, depois gerar relatório
ttr query --entity-type task --query "status=InProgress AND priority>=5" | \
  ttr report generate --type task --format csv --output high-priority-tasks.csv
```

### Usando com Search

Combinar resultados de busca com relatórios:

```bash
# Buscar tarefas, depois gerar relatório
ttr search "critical bug" --entity-type task | \
  ttr report generate --type task --format json --output search-results.json
```

## Melhores Práticas

1. **Usar Estatísticas Resumidas**: Sempre incluir `--summary` para métricas de visão geral
2. **Especificar Formato de Saída**: Escolher o formato que melhor atende suas necessidades (CSV para Excel, JSON para APIs)
3. **Filtrar Antes**: Usar filtros para reduzir tamanho do relatório e melhorar performance
4. **Agrupar Dados Relacionados**: Usar `--group-by` para relatórios categorizados
5. **Exportar para Arquivos**: Sempre usar `--output` para relatórios grandes para evitar overflow no console

## Troubleshooting

### Problemas Comuns

**Relatório retorna resultados vazios:**
- Verificar que filtros correspondem a dados existentes
- Verificar códigos de projeto/empresa estão corretos
- Garantir que entidades existem no workspace

**Geração de relatório falha:**
- Verificar permissões de arquivo no diretório de saída
- Verificar template existe (se usando `--template`)
- Garantir sintaxe de filtro válida

**Problemas de performance:**
- Usar filtros para limitar dados
- Evitar agrupamento em grandes conjuntos de dados
- Considerar exportação em vez de saída no console

---

**Veja Também:**
- [Guia do Sistema de Consultas](./query-system.md)
- [Guia do Sistema de Busca](./search-system.md)
- [Guia CPM](./cpm.md)

