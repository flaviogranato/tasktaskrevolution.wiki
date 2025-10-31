# Tutorial Completo

Um guia abrangente cobrindo todos os aspectos do TaskTaskRevolution, desde operações básicas até recursos avançados.

## Índice

1. [Começando](#começando)
2. [Gerenciamento de Entidades](#gerenciamento-de-entidades)
3. [Recursos Avançados](#recursos-avançados)
4. [Fluxos de Trabalho](#fluxos-de-trabalho)
5. [Melhores Práticas](#melhores-práticas)

## Começando

### Configuração Inicial

```bash
# Inicializar com configuração completa
ttr init \
  --name "Gerente de Projetos" \
  --email "pm@exemplo.com" \
  --company-name "Soluções Tech Inc" \
  --timezone "America/Sao_Paulo" \
  --work-hours-start "09:00" \
  --work-hours-end "18:00" \
  --work-days "monday,tuesday,wednesday,thursday,friday"
```

### Workspace com Exemplos

Para um início mais rápido com dados de exemplo:

```bash
ttr workspace init --with-examples
```

Isso cria empresas, projetos, tarefas e recursos de exemplo para explorar.

## Gerenciamento de Entidades

### Empresas

Empresas são a estrutura organizacional de nível superior.

#### Criar Empresa

```bash
ttr create company \
  --name "Corporação Acme" \
  --code "ACME" \
  --description "Provedor global de soluções tecnológicas"
```

### Projetos

Projetos organizam trabalho dentro de empresas.

#### Criar Projeto (Básico)

```bash
ttr create project \
  --name "Plataforma E-Commerce" \
  --code "ECOMM-001" \
  --company "ACME" \
  --start-date "2025-02-01" \
  --end-date "2025-12-31" \
  --description "Construir nova plataforma e-commerce"
```

#### Criar Projeto com Orçamento

```bash
ttr create project \
  --name "Plataforma E-Commerce" \
  --code "ECOMM-001" \
  --company "ACME" \
  --start-date "2025-02-01" \
  --end-date "2025-12-31" \
  --budget 500000 \
  --currency "USD"
```

#### Criar Projeto a Partir de Template

```bash
ttr create project \
  --name "App Mobile" \
  --code "MOBILE-001" \
  --company "ACME" \
  --start-date "2025-03-01" \
  --end-date "2025-09-30" \
  --template "mobile-app" \
  --template-vars "app_name=MyApp,platform=ios,android"
```

#### Listar Projetos com Filtros

```bash
# Todos os projetos
ttr list projects

# Projetos em uma empresa
ttr list projects --company ACME

# Usar query para filtros avançados
ttr query --entity-type project --query "status=active AND budget>100000"
```

#### Atualizar Projeto

```bash
ttr update project \
  --code "ECOMM-001" \
  --company "ACME" \
  --name "Plataforma E-Commerce v2" \
  --end-date "2026-01-31" \
  --description "Escopo e cronograma atualizados"
```

### Tarefas

Tarefas são itens de trabalho dentro de projetos.

#### Criar Tarefa (Básico)

```bash
ttr create task \
  --name "Projetar Interface do Usuário" \
  --code "TASK-001" \
  --project "ECOMM-001" \
  --company "ACME" \
  --start-date "2025-02-01" \
  --due-date "2025-02-28" \
  --description "Projetar componentes UI para fluxo de checkout"
```

#### Criar Tarefa com Múltiplos Recursos

```bash
ttr create task \
  --name "Implementar Gateway de Pagamento" \
  --code "TASK-002" \
  --project "ECOMM-001" \
  --company "ACME" \
  --start-date "2025-03-01" \
  --due-date "2025-03-31" \
  --assigned-resources "DEV-001,DEV-002,QA-001"
```

#### Criar Tarefa via Subcomando Task

```bash
ttr task create \
  --name "Configurar Banco de Dados" \
  --code "TASK-003" \
  --project "ECOMM-001" \
  --company "ACME" \
  --start-date "2025-02-01" \
  --due-date "2025-02-15"
```

#### Listar Tarefas

```bash
# Todas as tarefas
ttr list tasks

# Tarefas em um projeto
ttr list tasks --project ECOMM-001

# Tarefas em uma empresa
ttr list tasks --company ACME

# Filtros combinados
ttr list tasks --project ECOMM-001 --company ACME
```

#### Atualizar Tarefa

```bash
ttr update task \
  --code "TASK-001" \
  --project "ECOMM-001" \
  --company "ACME" \
  --due-date "2025-03-05" \
  --description "Escopo estendido: incluir design responsivo mobile"
```

#### Descrever Tarefa

```bash
ttr task describe \
  --code "TASK-001" \
  --project "ECOMM-001" \
  --company "ACME"
```

### Recursos

Recursos são pessoas que trabalham em projetos.

#### Criar Recurso

```bash
ttr create resource \
  --name "Joana Silva" \
  --code "DEV-001" \
  --type "Desenvolvedora Sênior" \
  --email "joana@acme.com" \
  --company "ACME" \
  --description "Desenvolvedora full-stack com 10 anos de experiência"
```

#### Criar Recurso com Datas

```bash
ttr create resource \
  --name "João Silva" \
  --code "DEV-002" \
  --type "Desenvolvedor" \
  --email "joao@acme.com" \
  --company "ACME" \
  --start-date "2025-02-01" \
  --end-date "2025-12-31"
```

#### Gerenciamento de Recursos

```bash
# Adicionar folga
ttr resource time-off \
  --resource "DEV-001" \
  --start-date "2025-06-01" \
  --end-date "2025-06-07" \
  --hours 40 \
  --description "Férias de verão"

# Adicionar férias
ttr resource vacation \
  --resource "DEV-001" \
  --start-date "2025-12-20" \
  --end-date "2026-01-05" \
  --description "Férias de fim de ano" \
  --with-compensation

# Atualizar recurso
ttr update resource \
  --code "DEV-001" \
  --company "ACME" \
  --type "Desenvolvedora Líder" \
  --email "joana.silva@acme.com"

# Desativar recurso
ttr resource deactivate --code "DEV-002"
```

## Recursos Avançados

### Dependências de Tarefas

Vincule tarefas para criar dependências:

```bash
# Vincular tarefas (Finish-to-Start por padrão)
ttr link tasks \
  --predecessor "TASK-001" \
  --successor "TASK-002"

# Vincular com tipo de dependência específico
ttr link tasks \
  --predecessor "TASK-001" \
  --successor "TASK-002" \
  --type "FS"  # Finish-to-Start (padrão)
  # Outros tipos: SS (Start-to-Start), FF (Finish-to-Finish), SF (Start-to-Finish)

# Vincular com lag
ttr link tasks \
  --predecessor "TASK-001" \
  --successor "TASK-002" \
  --lag-days 2
```

### Sistema de Consultas

Encontre entidades com consultas poderosas:

```bash
# Encontrar todos os projetos ativos
ttr query --entity-type project --query "status=active"

# Encontrar tarefas devidas este mês
ttr query --entity-type task --query "due_date>=2025-02-01 AND due_date<=2025-02-28"

# Consulta complexa
ttr query --entity-type task \
  --query "project=ECOMM-001 AND assigned_resources CONTAINS 'DEV-001' AND status!=completed"

# Saída como JSON
ttr query --entity-type project --query "budget>100000" --format json
```

### Sistema de Busca

Busca de texto completo em todos os arquivos:

```bash
# Buscar texto
ttr search "gateway de pagamento"

# Buscar em tipo de entidade específico
ttr search "banco de dados" --entity-type task

# Busca sensível a maiúsculas/minúsculas
ttr search "Pagamento" --case-sensitive

# Busca com regex
ttr search "TASK-\d+" --regex

# Buscar com contexto
ttr search "correção de bug" --context-lines 5
```

### Relatórios

Gere relatórios abrangentes:

```bash
# Relatório de tarefas
ttr report generate \
  --type task \
  --format html \
  --output relatorio-tarefas.html

# Relatório de projeto com filtros
ttr report generate \
  --type project \
  --format csv \
  --filter "company=ACME" \
  --group-by status \
  --sort-by end_date

# Relatório de recursos
ttr report generate \
  --type resource \
  --format json \
  --output relatorio-recursos.json

# Relatório de empresa com resumo
ttr report generate \
  --type company \
  --format html \
  --include-summary
```

### Templates

Use templates de projeto para configuração rápida:

```bash
# Listar templates disponíveis
ttr template list

# Mostrar detalhes do template
ttr template show mobile-app

# Criar projeto a partir de template
ttr create project \
  --name "Novo App Mobile" \
  --code "MOBILE-002" \
  --company "ACME" \
  --start-date "2025-04-01" \
  --end-date "2025-10-31" \
  --template "mobile-app" \
  --template-vars "app_name=MyApp,platform=ios"
```

### Método do Caminho Crítico (CPM)

Calcule e visualize caminhos críticos:

```bash
# Obter resumo de dependências
ttr task dependency summary \
  --project "ECOMM-001" \
  --cpm

# Visualizar caminho crítico
ttr schedule cpm --project "ECOMM-001"

# Nivelamento de recursos
ttr schedule level-resources --project "ECOMM-001"
```

### Gerenciamento de Timezone

Gerencie equipes globais:

```bash
# Definir timezone para um recurso
ttr timezone set \
  --resource "DEV-001" \
  --timezone "America/New_York"

# Converter horários
ttr timezone convert \
  --from "UTC" \
  --to "America/Sao_Paulo" \
  --time "2025-02-01 14:00:00"

# Listar timezones
ttr timezone list
```

### Gerenciamento de Orçamento

Gerencie orçamentos de projetos:

```bash
# Criar um orçamento para um projeto
ttr budget create \
  --project "ECOMM-001" \
  --company "ACME" \
  --amount 500000 \
  --currency "USD"

# Mostrar detalhes do orçamento
ttr budget show \
  --project "ECOMM-001" \
  --company "ACME"

# Verificar status do orçamento (com alertas)
ttr budget status \
  --project "ECOMM-001" \
  --company "ACME"

# Atualizar valor do orçamento
ttr budget update \
  --project "ECOMM-001" \
  --company "ACME" \
  --amount 600000

# Listar todos os orçamentos
ttr budget list --company ACME
```

### Gerenciamento de Custos

Acompanhe e gerencie custos de projetos:

```bash
# Adicionar entrada de custo
ttr cost add \
  --resource "DEV-001" \
  --project "ECOMM-001" \
  --amount 150.00 \
  --cost-type hourly \
  --description "Trabalho de desenvolvimento"

# Adicionar custo para tarefa específica
ttr cost add \
  --resource "DEV-001" \
  --project "ECOMM-001" \
  --task "TASK-001" \
  --amount 500.00 \
  --cost-type fixed \
  --description "Implementação de funcionalidade"

# Calcular custos totais de um projeto
ttr cost calculate --project "ECOMM-001"

# Gerar relatório de custos
ttr cost report \
  --project "ECOMM-001" \
  --format html

# Gerenciar orçamento via comando cost
ttr cost budget set \
  --project "ECOMM-001" \
  --amount 500000 \
  --currency "USD"

# Verificar status do orçamento
ttr cost budget status --project "ECOMM-001"
```

### Validação de Dados

Valide seu workspace regularmente:

```bash
# Validação básica (verifica todas as entidades)
ttr validate

# Validação estrita (verificações adicionais)
ttr validate --strict

# Validar tipo de entidade específico
ttr validate --entity-type task

# Validar arquivo específico
ttr validate --file companies/ACME/company.yaml

# Saída verbosa
ttr validate --verbose
```

As verificações de validação incluem:
- **Integridade de Dados**: Campos faltando, valores inválidos
- **Consistência de Referências**: Referências válidas de empresa/projeto/tarefa
- **Regras de Negócio**: Intervalos de datas, restrições
- **Conformidade de Schema**: Correção da estrutura YAML
- **Campos Depreciados**: Avisa sobre versões antigas da API

## Fluxos de Trabalho

### Fluxo de Configuração Completo de Projeto

```bash
#!/bin/bash
# configuracao-completa.sh

COMPANY="ACME"
PROJECT="ECOMM-001"

# 1. Criar empresa
ttr create company --name "Corporação Acme" --code "$COMPANY"

# 2. Criar equipe
ttr create resource --name "Alice" --code "DEV-001" \
  --type "Desenvolvedora" --email "alice@acme.com" --company "$COMPANY"

ttr create resource --name "Bob" --code "DEV-002" \
  --type "Desenvolvedor" --email "bob@acme.com" --company "$COMPANY"

ttr create resource --name "Carol" --code "DSG-001" \
  --type "Designer" --email "carol@acme.com" --company "$COMPANY"

# 3. Criar projeto
ttr create project --name "E-Commerce" --code "$PROJECT" \
  --company "$COMPANY" --start-date "2025-02-01" --end-date "2025-12-31"

# 4. Criar tarefas
ttr create task --name "Projetar UI" --code "TASK-001" \
  --project "$PROJECT" --company "$COMPANY" \
  --start-date "2025-02-01" --due-date "2025-02-28" \
  --assigned-resources "DSG-001"

ttr create task --name "API Backend" --code "TASK-002" \
  --project "$PROJECT" --company "$COMPANY" \
  --start-date "2025-03-01" --due-date "2025-03-31" \
  --assigned-resources "DEV-001"

ttr create task --name "Frontend" --code "TASK-003" \
  --project "$PROJECT" --company "$COMPANY" \
  --start-date "2025-04-01" --due-date "2025-04-30" \
  --assigned-resources "DEV-002"

# 5. Vincular tarefas
ttr link tasks --predecessor "TASK-001" --successor "TASK-002"
ttr link tasks --predecessor "TASK-002" --successor "TASK-003"

# 6. Gerar relatório
ttr report generate --type project --format html --output relatorio.html

echo "✅ Configuração do projeto completa!"
```

### Fluxo Diário

```bash
# Manhã: Verificar o que é devido hoje
ttr query --entity-type task \
  --query "due_date=2025-02-15 AND status!=completed"

# Atualizar progresso da tarefa
ttr update task --code "TASK-001" --project "ECOMM-001" \
  --company "ACME" --description "50% completo - endpoints backend concluídos"

# Final do dia: Gerar relatório diário
ttr report generate --type task --format html \
  --filter "assigned_resources CONTAINS 'DEV-001'" \
  --output relatorio-diario.html
```

### Fluxo de Encerramento de Projeto

```bash
# 1. Completar todas as tarefas
# (Marcar tarefas como concluídas via YAML ou comandos update)

# 2. Gerar relatório final
ttr report generate --type project \
  --project "ECOMM-001" \
  --format pdf \
  --include-summary \
  --output relatorio-final.pdf

# 3. Arquivar projeto
ttr project cancel --code "ECOMM-001" --company "ACME"
```

## Melhores Práticas

### Convenções de Nomenclatura

- **Códigos de empresa**: Curtos, maiúsculas (ex: `ACME`, `TECH`)
- **Códigos de projeto**: Prefixo descritivo + número (ex: `ECOMM-001`, `MOBILE-001`)
- **Códigos de tarefa**: Prefixo do projeto + número (ex: `ECOMM-TASK-001`)
- **Códigos de recurso**: Prefixo de tipo + número (ex: `DEV-001`, `DSG-001`, `MGR-001`)

### Gerenciamento de Datas

- Sempre use o formato `AAAA-MM-DD`
- Seja consistente com timezones
- Defina datas de vencimento realistas
- Revise e atualize datas regularmente

### Alocação de Recursos

- Não sobrecarregue recursos
- Use limites WIP: `ttr wip set --resource DEV-001 --max-tasks 3`
- Verifique disponibilidade antes de atribuir
- Considere folgas e férias

### Dependências de Tarefas

- Crie dependências cedo
- Use tipos de dependência apropriados (FS, SS, FF, SF)
- Adicione tempo de lag/lead quando necessário
- Valide o grafo de dependências regularmente

### Relatórios

- Gere relatórios regularmente
- Use formatos diferentes para públicos diferentes
- Inclua resumos para executivos
- Mantenha relatórios históricos

## Solução de Problemas

### Problemas Comuns

**Entidade não encontrada:**
```bash
# Verificar se existe
ttr list projects --company ACME

# Verificar ortografia
ttr list companies
```

**Erros de formato de data:**
```bash
# Sempre use AAAA-MM-DD
# Errado: 15/02/2025
# Correto: 2025-02-15
```

**Dependências circulares:**
```bash
# Validar antes de salvar
ttr task dependency validate --project ECOMM-001
```

## Documentação Relacionada

- [Tutorial de Comandos Básicos](tutorial-comandos-basicos-PT) - Tutorial simples para iniciantes
- [Tutorial Agile](tutorial-agile-PT) - Fluxos de trabalho Agile
- [Referência CLI](cli-reference-PT) - Referência completa de comandos
- [Sistema de Consultas](query-system-PT) - Consultas avançadas
- [Guia de Relatórios](report-guide-PT) - Relatórios abrangentes

---

**Versão:** v0.7.0  
**Última Atualização:** 2025-01-31  
**Dificuldade:** Intermediário a Avançado



---

[← Voltar para Home](Home-PT) | [English Documentation](Complete-Tutorial-EN)
