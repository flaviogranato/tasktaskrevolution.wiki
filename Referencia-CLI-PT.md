# Referência de Comandos CLI

Referência completa de todos os comandos CLI do TaskTaskRevolution.

> **Documentação Relacionada:**
> - [Guia de Aliases CLI](#cli-aliases.md) - Atalhos de comandos
> - [Guia de Completions de Shell](#shell-completions.md) - Configuração de auto-completar
> - [Guias de Getting Started](Home-EN) - Instalação e configuração

## Estrutura de Comandos

Os comandos do TaskTaskRevolution seguem esta estrutura:

```bash
ttr <command> [subcommand] [options] [arguments]
```

## Opções Globais

Todos os comandos suportam estas opções globais:

- `--verbose` / `-v`: Habilitar saída verbosa
- `--quiet` / `-q`: Suprimir saída
- `--debug`: Habilitar modo debug
- `--json-logs`: Saída de logs em formato JSON
- `--help` / `-h`: Mostrar ajuda do comando

## Comandos de Workspace

### Inicializar Workspace

```bash
ttr init \
  --name "Seu Nome" \
  --email "seu@email.com" \
  --company "Sua Empresa" \
  [--timezone "UTC"] \
  [--work-hours-start "09:00"] \
  [--work-hours-end "18:00"] \
  [--work-days "monday,tuesday,wednesday,thursday,friday"]
```

**Alias:** Nenhum  
**Descrição:** Inicializar um novo workspace com configuração.

**Opções:**
- `--name` / `-n`: Nome do gerente (obrigatório)
- `--email` / `-e`: Email do gerente (obrigatório)
- `--company`: Nome da empresa (padrão: "Default Company")
- `--timezone` / `-t`: Timezone padrão (padrão: "UTC")
- `--work-hours-start`: Início das horas de trabalho (padrão: "09:00")
- `--work-hours-end`: Fim das horas de trabalho (padrão: "18:00")
- `--work-days`: Dias de trabalho (padrão: "monday,tuesday,wednesday,thursday,friday")

### Workspace com Exemplos

```bash
ttr workspace init [--with-examples] \
  [--name "Project Manager"] \
  [--email "manager@example.com"] \
  [--company-name "Tech Corp"] \
  [--company-code "TECH-001"] \
  [--timezone "UTC"] \
  [--yes]
```

**Descrição:** Inicializar workspace com dados de exemplo para início rápido.

**Opções:**
- `--with-examples`: Incluir empresas, projetos e tarefas de exemplo
- `--yes`: Pular prompts interativos

## Comandos de Gerenciamento de Entidades

### Criar Entidades

```bash
ttr create <entity> [options]
# Alias: ttr new <entity> [options]
```

#### Criar Empresa

```bash
ttr create company \
  --name "Tech Corp" \
  --code "TECH-001" \
  [--description "Descrição"]
```

**Opções:**
- `--name` / `-n`: Nome da empresa (obrigatório)
- `--code` / `-c`: Código da empresa (obrigatório)
- `--description` / `-d`: Descrição da empresa

#### Criar Projeto

```bash
ttr create project \
  --name "Aplicação Web" \
  --code "WEB-APP" \
  --start-date "2024-01-01" \
  --end-date "2024-12-31" \
  [--company "TECH-001"] \
  [--description "Descrição"] \
  [--template "template-name"] \
  [--template-vars "key1=value1,key2=value2"] \
  [--budget 50000.0] \
  [--currency "USD"]
```

**Opções:**
- `--name` / `-n`: Nome do projeto (obrigatório)
- `--code`: Código do projeto (auto-gerado se não fornecido)
- `--company`: Código da empresa
- `--start-date`: Data de início YYYY-MM-DD (obrigatório)
- `--end-date`: Data de término YYYY-MM-DD (obrigatório)
- `--description` / `-d`: Descrição do projeto
- `--template`: Nome do template
- `--template-vars`: Variáveis do template (pares key=value)
- `--budget`: Valor inicial do orçamento
- `--currency`: Moeda do orçamento (padrão: "USD")

#### Criar Tarefa

```bash
ttr create task \
  --name "Implementar Login" \
  --start-date "2024-01-01" \
  --due-date "2024-01-15" \
  [--code "TASK-001"] \
  [--project "WEB-APP"] \
  [--company "TECH-001"] \
  [--description "Descrição"] \
  [--assigned-resources "DEV-001,DEV-002"]
```

**Opções:**
- `--name` / `-n`: Nome da tarefa (obrigatório)
- `--code`: Código da tarefa (auto-gerado se não fornecido)
- `--project` / `-p`: Código do projeto
- `--company`: Código da empresa
- `--start-date`: Data de início YYYY-MM-DD (obrigatório)
- `--due-date`: Data de vencimento YYYY-MM-DD (obrigatório)
- `--description` / `-d`: Descrição da tarefa
- `--assigned-resources`: Códigos de recursos separados por vírgula

#### Criar Recurso

```bash
ttr create resource \
  --name "John Doe" \
  --type "Developer" \
  --email "john@example.com" \
  [--code "DEV-001"] \
  [--company "TECH-001"] \
  [--description "Descrição"] \
  [--start-date "2024-01-01"] \
  [--end-date "2024-12-31"]
```

**Opções:**
- `--name` / `-n`: Nome do recurso (obrigatório)
- `--type` / `-t`: Tipo de recurso (obrigatório)
- `--email` / `-e`: Email do recurso (obrigatório)
- `--code`: Código do recurso (auto-gerado se não fornecido)
- `--company`: Código da empresa
- `--description` / `-d`: Descrição do recurso
- `--start-date`: Data de início YYYY-MM-DD
- `--end-date`: Data de término YYYY-MM-DD

### Listar Entidades

```bash
ttr list <entity> [options]
# Alias: ttr ls <entity> [options]
```

#### Listar Empresas

```bash
ttr list companies
```

#### Listar Projetos

```bash
ttr list projects [--company "TECH-001"]
```

**Opções:**
- `--company` / `-c`: Filtrar por código da empresa

#### Listar Tarefas

```bash
ttr list tasks [--project "WEB-APP"] [--company "TECH-001"]
```

**Opções:**
- `--project` / `-p`: Filtrar por código do projeto
- `--company` / `-c`: Filtrar por código da empresa

#### Listar Recursos

```bash
ttr list resources [--company "TECH-001"]
```

**Opções:**
- `--company` / `-c`: Filtrar por código da empresa

### Atualizar Entidades

```bash
ttr update <entity> [options]
# Alias: ttr edit <entity> [options]
```

#### Atualizar Projeto

```bash
ttr update project \
  --code "WEB-APP" \
  [--company "TECH-001"] \
  [--name "Novo Nome"] \
  [--description "Nova Descrição"] \
  [--start-date "2024-02-01"] \
  [--end-date "2024-12-31"]
```

#### Atualizar Tarefa

```bash
ttr update task \
  --code "TASK-001" \
  [--project "WEB-APP"] \
  [--company "TECH-001"] \
  [--name "Novo Nome"] \
  [--description "Nova Descrição"] \
  [--start-date "2024-02-01"] \
  [--due-date "2024-02-15"]
```

#### Atualizar Recurso

```bash
ttr update resource \
  --code "DEV-001" \
  [--company "TECH-001"] \
  [--name "Novo Nome"] \
  [--type "Novo Tipo"] \
  [--email "new@email.com"] \
  [--description "Nova Descrição"]
```

### Deletar Entidades

```bash
ttr delete <entity> [options]
# Alias: ttr rm <entity> [options]
```

**Nota:** Entidades são soft-deleted (marcadas como canceladas) em vez de fisicamente removidas.

#### Deletar Projeto

```bash
ttr delete project --code "WEB-APP" [--company "TECH-001"]
```

#### Deletar Tarefa

```bash
ttr delete task --code "TASK-001" [--project "WEB-APP"] [--company "TECH-001"]
```

#### Deletar Recurso

```bash
ttr delete resource --code "DEV-001" [--company "TECH-001"]
```

### Descrever Entidades

#### Descrever Empresa

```bash
ttr company describe --code "TECH-001"
```

#### Descrever Projeto

```bash
ttr project describe --code "WEB-APP" --company "TECH-001"
```

#### Descrever Tarefa

```bash
ttr task describe --code "TASK-001" --project "WEB-APP" --company "TECH-001"
```

#### Descrever Recurso

```bash
ttr resource describe --code "DEV-001"
```

## Comandos de Gerenciamento de Tarefas

### Operações Específicas de Tarefas

```bash
ttr task <subcommand> [options]
```

#### Criar Tarefa

```bash
ttr task create \
  --name "Nome da Tarefa" \
  --code "TASK-001" \
  --project "WEB-APP" \
  --company "TECH-001" \
  --start-date "2024-01-01" \
  --due-date "2024-01-15" \
  [--description "Descrição"] \
  [--assigned-resources "DEV-001,DEV-002"]
```

#### Atribuir Recurso a Tarefa

```bash
ttr task assign-resource \
  --task "TASK-001" \
  --resource "DEV-001" \
  --project "WEB-APP" \
  --company "TECH-001"
```

#### Vincular Tarefas

```bash
ttr task link \
  --from "TASK-001" \
  --to "TASK-002" \
  --project "WEB-APP" \
  --company "TECH-001"
```

#### Desvincular Tarefas

```bash
ttr task unlink \
  --from "TASK-001" \
  --to "TASK-002" \
  --project "WEB-APP" \
  --company "TECH-001"
```

#### Dependências de Tarefas

```bash
# Adicionar dependência
ttr task dependency add \
  --predecessor "TASK-1" \
  --successor "TASK-2" \
  --dependency-type FS \
  [--lag-days 2] \
  [--lead-days 1] \
  [--description "Descrição"]

# Listar dependências
ttr task dependency list [--task "TASK-1"] [--project "PROJ-1"]

# Remover dependência
ttr task dependency remove \
  --predecessor "TASK-1" \
  --successor "TASK-2"

# Resumo de dependências com CPM
ttr task dependency summary \
  [--cpm] \
  [--project "PROJ-1"] \
  [--format json] \
  [--no-earlier-than TASK-1=2025-01-10] \
  [--no-later-than TASK-5=2025-02-01]

# Validar dependências
ttr task dependency validate [--project "PROJ-1"]
```

**Tipos de Dependência:** FS, SS, FF, SF  
**Formatos de Saída:** table, json

## Comandos de Gerenciamento de Recursos

### Operações Específicas de Recursos

```bash
ttr resource <subcommand> [options]
```

#### Criar Recurso

```bash
ttr resource create \
  --name "John Doe" \
  --type "Developer" \
  --code "DEV-001" \
  --email "john@example.com" \
  [--description "Descrição"]
```

#### Criar Time Off

```bash
ttr resource time-off \
  --resource "DEV-001" \
  --start-date "2024-12-25" \
  --end-date "2024-12-31" \
  --hours 40 \
  [--description "Férias de fim de ano"]
```

#### Criar Férias

```bash
ttr resource vacation \
  --resource "DEV-001" \
  --start-date "2024-12-25" \
  --end-date "2024-12-31" \
  [--description "Férias de fim de ano"] \
  [--with-compensation]
```

#### Desativar Recurso

```bash
ttr resource deactivate --code "DEV-001"
```

## Comandos Link e Unlink

### Vincular Tarefas

```bash
ttr link tasks \
  --from "TASK-001" \
  --to "TASK-002" \
  --project "WEB-APP" \
  --company "TECH-001"
```

### Desvincular Tarefas

```bash
ttr unlink tasks \
  --from "TASK-001" \
  --to "TASK-002" \
  --project "WEB-APP" \
  --company "TECH-001"
```

## Comandos de Consulta e Busca

### Consultar Entidades

```bash
ttr query \
  --query "status = 'active' AND priority >= 5" \
  --entity-type project \
  [--format table|json]
# Alias: ttr q
```

**Opções:**
- `--query`: String de consulta (obrigatório)
- `--entity-type`: Tipo de entidade (project, task, resource, company) (padrão: "project")
- `--format`: Formato de saída (padrão: "table")

**Veja:** [Guia do Sistema de Consulta](#query-system.md)

### Buscar

```bash
ttr search "termo de busca" \
  [--entity-type project|task|resource|company] \
  [--format table|json|csv|list|compact|grouped|highlighted] \
  [--case-sensitive] \
  [--whole-word] \
  [--regex] \
  [--metadata-only] \
  [--content-only] \
  [--max-results 100] \
  [--context-lines 2] \
  [--file-type task] \
  [--min-score 0.5] \
  [--max-score 1.0] \
  [--min-matches 1] \
  [--max-matches 10] \
  [--include-path "**/*.yaml"] \
  [--exclude-path "**/node_modules/**"] \
  [--stats] \
  [--workspace "."]
# Alias: ttr s
```

**Opções:**
- String de busca (obrigatório)
- `--entity-type`: Filtrar por tipo de entidade
- `--format`: Formato de saída (padrão: "table")
- `--case-sensitive`: Busca sensível a maiúsculas/minúsculas
- `--whole-word`: Correspondência de palavra inteira
- `--regex`: Usar padrão regex
- `--metadata-only`: Buscar apenas em metadados YAML
- `--content-only`: Buscar apenas em conteúdo
- `--max-results`: Número máximo de resultados
- `--context-lines`: Linhas de contexto para mostrar (padrão: 2)
- `--file-type`: Filtrar por tipo de arquivo
- `--min-score` / `--max-score`: Limites de pontuação
- `--min-matches` / `--max-matches`: Limites de contagem de correspondências
- `--include-path` / `--exclude-path`: Padrões de caminho
- `--stats`: Mostrar estatísticas de busca
- `--workspace`: Caminho do workspace (padrão: diretório atual)

**Veja:** [Guia do Sistema de Busca](#search-system.md)

## Comandos de Relatórios

### Gerar Relatórios

```bash
ttr report generate \
  --type task|project|resource|company \
  --format json|csv|yaml|pdf \
  [--output "report.json"] \
  [--filter "field:value"] \
  [--group-by "field"] \
  [--sort-by "field"] \
  [--sort-order ascending|descending] \
  [--summary] \
  [--template "template-name"] \
  [--project "WEB-APP"] \
  [--company "TECH-001"] \
  [--resource "DEV-001"]
```

**Opções:**
- `--type` / `-t`: Tipo de relatório (obrigatório)
- `--format` / `-f`: Formato de saída (padrão: "json")
- `--output` / `-o`: Caminho do arquivo de saída
- `--filter`: Filtrar por field:value (pode especificar múltiplos)
- `--group-by`: Agrupar resultados por campo
- `--sort-by`: Ordenar por campo
- `--sort-order`: Ordem de classificação (padrão: "ascending")
- `--summary`: Incluir estatísticas resumidas
- `--template`: Nome do template
- `--project`: Filtrar por código do projeto
- `--company`: Filtrar por código da empresa
- `--resource`: Filtrar por código do recurso

**Veja:** [Guia de Relatórios](#report-guide.md)

## Comandos de Templates

### Operações de Template

```bash
ttr template <subcommand> [options]
# Alias: ttr tmpl
```

#### Listar Templates

```bash
ttr template list
```

#### Mostrar Template

```bash
ttr template show --name "web-app"
```

#### Criar a Partir de Template

```bash
ttr template create \
  --template "web-app" \
  --name "Minha Aplicação Web" \
  --code "WEB-APP-001" \
  --company "TECH-001" \
  [--params "key1=value1,key2=value2"]
```

**Veja:** [Guia de Templates](#template-guide.md)

## Comandos de Agendamento

### Gerenciamento de Agendamento

```bash
ttr schedule <subcommand> [options]
```

#### Criar Agendamento

```bash
ttr schedule create \
  --project "PROJ-1" \
  [--start-date "2024-01-01"] \
  [--company "COMP-1"]
```

#### Agendamento Automático (CPM)

```bash
ttr schedule auto \
  --project "PROJ-1" \
  [--company "COMP-1"] \
  [--format table|json]
```

#### Caminho Crítico

```bash
ttr schedule critical-path \
  --project "PROJ-1" \
  [--company "COMP-1"] \
  [--format table|json]
```

#### Nivelamento de Recursos

```bash
ttr schedule level-resources \
  --project "PROJ-1" \
  [--company "COMP-1"] \
  [--max-parallel 1] \
  [--prefer-shortest] \
  [--prefer-low-successors] \
  [--max-shift-per-task 5] \
  [--format table|json]
```

**Opções:**
- `--project`: Código do projeto (obrigatório)
- `--company`: Código da empresa
- `--format`: Formato de saída (padrão: "table")
- `--max-parallel`: Máximo de tarefas paralelas
- `--prefer-shortest`: Preferir tarefas mais curtas ao nivelar
- `--prefer-low-successors`: Preferir tarefas com menos sucessores
- `--max-shift-per-task`: Máximo de dias para deslocar por tarefa

**Veja:** [Guia CPM](#cpm.md)

## Comandos de Custo e Orçamento

### Gerenciamento de Custos

```bash
ttr cost <subcommand> [options]
```

#### Adicionar Custo

```bash
ttr cost add \
  --resource "RES-1" \
  --amount 100.0 \
  --cost-type hourly|fixed|material|travel \
  --project "PROJ-1" \
  [--task "TASK-1"] \
  [--description "Descrição"]
```

#### Calcular Custos

```bash
ttr cost calculate --project "PROJ-1"
```

#### Relatório de Custos

```bash
ttr cost report \
  --project "PROJ-1" \
  [--format table|json|csv]
```

#### Gerenciamento de Orçamento

```bash
# Definir orçamento
ttr cost budget set \
  --project "PROJ-1" \
  --amount 50000.0 \
  [--currency "USD"]

# Mostrar status do orçamento
ttr cost budget status --project "PROJ-1"

# Atualizar orçamento
ttr cost budget update \
  --project "PROJ-1" \
  --amount 60000.0
```

### Comandos de Orçamento

```bash
ttr budget <subcommand> [options]
```

#### Criar Orçamento

```bash
ttr budget create \
  --project "PROJ-1" \
  --amount 50000.0 \
  [--company "COMP-1"] \
  [--currency "USD"] \
  [--created-by "system"]
```

#### Mostrar Orçamento

```bash
ttr budget show \
  --project "PROJ-1" \
  [--company "COMP-1"]
```

#### Atualizar Orçamento

```bash
ttr budget update \
  --project "PROJ-1" \
  --amount 60000.0 \
  [--company "COMP-1"]
```

## Comandos de Timezone

### Gerenciamento de Timezone

```bash
ttr timezone <subcommand> [options]
```

#### Definir Timezone

```bash
ttr timezone set \
  --timezone "America/New_York" \
  [--global] \
  [--project "PROJ-1"]
```

#### Converter Horário

```bash
ttr timezone convert \
  --from "UTC" \
  --to "America/New_York" \
  --time "2024-01-15 14:00:00" \
  [--multiple]
```

#### Listar Timezones

```bash
ttr timezone list \
  [--country "US"] \
  [--region "America"] \
  [--common] \
  [--format table]
```

#### Sincronizar Agendamentos

```bash
ttr timezone sync \
  --project "Global Project" \
  --timezone "UTC" \
  --start "2024-01-15 09:00:00" \
  --end "2024-01-15 17:00:00" \
  [--add-participant "alice@company.com" --timezone "America/New_York" --required] \
  [--coordinate] \
  [--detect-conflicts] \
  [--resolve-conflicts]
```

#### Relatório de Timezone

```bash
ttr timezone report \
  [--format json|csv] \
  [--output "report.json"] \
  [--metrics performance|collaboration]
```

**Veja:** [Guia do Sistema de Timezone](#timezone-system.md)

## Comandos Agile

### Gerenciamento Agile

```bash
ttr agile <subcommand> [options]
```

#### Gerenciamento de Sprint

```bash
# Criar sprint
ttr agile sprint create \
  --name "Sprint 1" \
  --project "WEB-APP" \
  --start-date "2024-01-01" \
  --end-date "2024-01-14" \
  [--capacity 80] \
  [--team-members "DEV-001,DEV-002"]

# Iniciar sprint
ttr agile sprint start --sprint-id "SPRINT-001"

# Completar sprint
ttr agile sprint complete --sprint-id "SPRINT-001"

# Listar sprints
ttr agile sprint list [--project "WEB-APP"] [--status Active]

# Mostrar sprint
ttr agile sprint show --sprint-id "SPRINT-001"

# Adicionar objetivo
ttr agile sprint add-goal --sprint-id "SPRINT-001" --goal "Completar login"

# Adicionar tarefa
ttr agile sprint add-task --sprint-id "SPRINT-001" --task-id "TASK-001"
```

#### Gerenciamento Kanban

```bash
# Criar quadro
ttr agile kanban create \
  --name "Development Board" \
  --project "WEB-APP" \
  [--default]

# Listar quadros
ttr agile kanban list [--project "WEB-APP"]

# Mostrar quadro
ttr agile kanban show --board-id "BOARD-001"

# Mover tarefa
ttr agile kanban move-task \
  --board-id "BOARD-001" \
  --task-id "TASK-001" \
  --from "To Do" \
  --to "In Progress"

# Definir limite WIP
ttr agile kanban set-wip-limit \
  --board-id "BOARD-001" \
  --column-id "In Progress" \
  --limit 5
```

#### Gráficos de Burndown

```bash
# Gerar burndown
ttr agile burndown generate \
  --sprint-id "SPRINT-001" \
  [--format json|csv]

# Saúde do sprint
ttr agile burndown health --sprint-id "SPRINT-001"

# Predizer conclusão
ttr agile burndown predict --sprint-id "SPRINT-001"
```

#### Rastreamento de Velocidade

```bash
# Mostrar velocidade
ttr agile velocity show --team-id "TEAM-001"

# Relatório de velocidade
ttr agile velocity report \
  --team-id "TEAM-001" \
  [--format json|csv]

# Tendência de velocidade
ttr agile velocity trend --team-id "TEAM-001"

# Analisar velocidade
ttr agile velocity analyze --team-id "TEAM-001"
```

#### Relatórios Agile

```bash
# Relatório de sprint
ttr agile report sprint \
  --sprint-id "SPRINT-001" \
  [--format json] \
  [--output "report.json"]

# Relatório de velocidade
ttr agile report velocity \
  --team-id "TEAM-001" \
  [--format json] \
  [--output "report.json"]

# Relatório Kanban
ttr agile report kanban \
  --board-id "BOARD-001" \
  [--format json] \
  [--output "report.json"]

# Dashboard
ttr agile report dashboard \
  [--project "WEB-APP"] \
  [--format json] \
  [--output "dashboard.json"]
```

**Veja:** [Guia Agile](#agile-guide.md)

## Comandos WIP

### Gerenciamento de Work In Progress

```bash
ttr wip <subcommand> [options]
```

#### Definir Limites WIP

```bash
ttr wip set \
  --resource "DEV-001" \
  [--max-tasks 5] \
  [--max-projects 3] \
  [--max-allocation 80]
```

**Opções:**
- `--resource` / `-r`: Código do recurso (obrigatório)
- `--max-tasks` / `-t`: Máximo de tarefas concorrentes (padrão: 5)
- `--max-projects` / `-p`: Máximo de projetos concorrentes (padrão: 3)
- `--max-allocation` / `-a`: Porcentagem máxima de alocação (padrão: 100)

#### Status WIP

```bash
ttr wip status --resource "DEV-001"
```

#### Listar Status WIP

```bash
ttr wip list \
  [--status "Within Limits|Approaching Limit|Exceeded"] \
  [--enabled-only]
```

#### Desabilitar Limites WIP

```bash
ttr wip disable --resource "DEV-001"
```

**Veja:** [Guia WIP](#wip-guide.md)

## Comandos de Validação

### Validar Sistema

```bash
ttr validate <subcommand> [options]
# Alias: ttr check <subcommand> [options]
```

#### Validar Regras de Negócio

```bash
ttr validate business-rules \
  [--format table|json|csv] \
  [--output "report.json"] \
  [--strict] \
  [--include-warnings] \
  [--verbose]
```

#### Validar Integridade de Dados

```bash
ttr validate data-integrity \
  [--format table|json|csv] \
  [--output "report.json"] \
  [--strict] \
  [--include-warnings] \
  [--verbose]
```

#### Validar Entidades

```bash
ttr validate entities \
  [--format table|json|csv] \
  [--output "report.json"] \
  [--strict] \
  [--include-warnings] \
  [--verbose]
```

#### Validar Sistema

```bash
ttr validate system \
  [--format table|json|csv] \
  [--output "report.json"] \
  [--strict] \
  [--include-warnings] \
  [--verbose]
```

**Opções:**
- `--format`: Formato de saída (padrão: "table")
- `--output`: Caminho do arquivo de saída
- `--strict`: Falhar em erros de validação
- `--include-warnings`: Incluir avisos na saída
- `--verbose`: Saída verbosa

## Comandos Build e Serve

### Construir Site Estático

```bash
ttr build \
  [--output "dist"] \
  [--base-url "https://example.com"]
```

**Opções:**
- `--output` / `-o`: Diretório de saída (padrão: "dist")
- `--base-url`: URL base do site (padrão: "https://example.com")

### Servir Arquivos HTML

```bash
ttr serve \
  [--port 3000] \
  [--host "localhost"] \
  [--directory "dist"] \
  [--live-reload] \
  [--cors] \
  [--debug]
```

**Opções:**
- `--port` / `-p`: Número da porta (padrão: 3000)
- `--host`: Host para vincular (padrão: "localhost")
- `--directory` / `-d`: Diretório para servir (padrão: "dist")
- `--live-reload`: Habilitar live reload
- `--cors`: Habilitar CORS para desenvolvimento
- `--debug`: Habilitar modo debug

## Comandos de Migração

### Migrar Dados

```bash
ttr migrate <subcommand> [options]
```

#### Migrar Manifests

```bash
ttr migrate manifests \
  [--dry-run] \
  [--force] \
  [--backup]
```

#### Migrar para ID-based

```bash
ttr migrate to-id-based \
  [--dry-run] \
  [--force] \
  [--backup]
```

#### Status de Migração

```bash
ttr migrate status
```

#### Reverter Migração

```bash
ttr migrate rollback [--backup-dir "backup/"]
```

**Veja:** [Guia de Migração](#migration-guide.md)

## Comandos de Completions

### Completions de Shell

```bash
ttr completions \
  [--shell bash|zsh|fish|powershell|elvish] \
  [--install] \
  [--output-dir "~/.local/share/bash-completion/completions"] \
  [--help]
```

**Opções:**
- `--shell` / `-s`: Tipo de shell
- `--install`: Instalar completions em arquivos
- `--output-dir`: Diretório de saída para completions instalados
- `--help`: Mostrar ajuda de instalação

**Veja:** [Guia de Completions de Shell](#shell-completions.md)

## Comandos de Teste

### Test Data

```bash
ttr test-data <subcommand> [options]
```

#### Executar Validação de Dados

```bash
ttr test-data run
```

#### Gerar Relatório de Validação

```bash
ttr test-data report
```

#### Validar Tipo de Entidade

```bash
ttr test-data validate [--entity-type project|task|resource|company]
```

### Testes E2E

```bash
ttr test-e2e <subcommand> [options]
```

## Aliases de Comandos

Para conveniência, TaskTaskRevolution fornece aliases para comandos comuns:

| Alias | Comando Completo | Descrição |
|-------|------------------|-----------|
| `new` | `create` | Criar novas entidades |
| `ls` | `list` | Listar entidades |
| `edit` | `update` | Atualizar entidades |
| `rm` | `delete` | Deletar entidades |
| `check` | `validate` | Validar sistema |
| `q` | `query` | Consultar entidades |
| `s` | `search` | Buscar arquivos |
| `tmpl` | `template` | Gerenciamento de templates |

**Veja:** [Guia de Aliases CLI](#cli-aliases.md)

## Opções Comuns

Muitos comandos compartilham opções comuns:

### Formatos de Saída

- `--format table|json|csv|yaml|pdf`: Especificar formato de saída
- `--output` / `-o`: Caminho do arquivo de saída

### Filtragem

- `--project` / `-p`: Filtrar por código do projeto
- `--company` / `-c`: Filtrar por código da empresa
- `--resource` / `-r`: Filtrar por código do recurso

### Opções de Contexto

- `--workspace`: Caminho do workspace (padrão: diretório atual)
- `--yes`: Pular prompts interativos

## Obtendo Ajuda

### Ajuda Geral

```bash
ttr --help
ttr <command> --help
ttr <command> <subcommand> --help
```

### Ajuda Específica de Comando

```bash
ttr create --help
ttr list --help
ttr validate --help
```

## Exemplos

### Fluxo de Trabalho Completo

```bash
# Inicializar workspace
ttr init --name "John Doe" --email "john@example.com" --company "Tech Corp"

# Criar empresa
ttr create company --name "Tech Corp" --code "TECH-001"

# Criar projeto
ttr create project --name "Web App" --code "WEB-APP" --company "TECH-001" \
  --start-date "2024-01-01" --end-date "2024-12-31"

# Criar recurso
ttr create resource --name "Developer" --type "Developer" --code "DEV-001" \
  --email "dev@example.com" --company "TECH-001"

# Criar tarefa
ttr create task --name "Login Feature" --code "TASK-001" --project "WEB-APP" \
  --company "TECH-001" --start-date "2024-01-01" --due-date "2024-01-15"

# Atribuir recurso
ttr task assign-resource --task "TASK-001" --resource "DEV-001" \
  --project "WEB-APP" --company "TECH-001"

# Vincular tarefas
ttr link tasks --from "TASK-001" --to "TASK-002" --project "WEB-APP" \
  --company "TECH-001"

# Gerar relatório
ttr report generate --type task --format json --output tasks.json

# Validar
ttr validate system
```

---

**Veja Também:**
- [Guia de Aliases CLI](#cli-aliases.md) - Atalhos de comandos
- [Guia de Completions de Shell](#shell-completions.md) - Auto-completar
- [Guias de Getting Started](Home-EN) - Instalação e configuração
- [FAQ](#faq.md) - Perguntas frequentes
