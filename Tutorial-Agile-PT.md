# Tutorial Agile

Um guia abrangente para usar TaskTaskRevolution com metodologias Agile (Scrum e Kanban).

## Visão Geral

O TaskTaskRevolution fornece suporte integrado para:
- **Sprints** - Iterações com prazo definido
- **Quadros Kanban** - Gerenciamento visual de fluxo de trabalho
- **Gráficos Burndown** - Acompanhar progresso ao longo do tempo
- **Rastreamento de Velocidade** - Medir desempenho da equipe
- **Relatórios Agile** - Métricas abrangentes de Agile

## Começando com Agile

### Pré-requisitos

Antes de configurar fluxos de trabalho Agile:
1. Criar uma empresa
2. Criar projetos
3. Criar recursos (membros da equipe)
4. Criar tarefas

### Configuração Rápida

```bash
# 1. Inicializar workspace
ttr init --name "Scrum Master" --email "scrum@exemplo.com"

# 2. Criar empresa
ttr create company --name "Equipe Agile" --code "AGILE"

# 3. Criar membros da equipe
ttr create resource --name "Alice" --code "DEV-001" \
  --type "Desenvolvedora" --email "alice@exemplo.com" --company "AGILE"
ttr create resource --name "Bob" --code "DEV-002" \
  --type "Desenvolvedor" --email "bob@exemplo.com" --company "AGILE"

# 4. Criar projeto
ttr create project --name "Product Backlog" --code "PROD-001" \
  --company "AGILE" --start-date "2025-02-01" --end-date "2025-12-31"
```

## Gerenciamento de Sprint

### Criar um Sprint

```bash
ttr agile sprint create \
  --name "Sprint 1" \
  --project "PROD-001" \
  --start-date "2025-02-03" \
  --end-date "2025-02-14" \
  --capacity 80 \
  --team-members "DEV-001,DEV-002"
```

**Parâmetros:**
- `--name`: Nome do sprint (ex: "Sprint 1", "Sprint 2025.02")
- `--project`: Código do projeto
- `--start-date`: Início do sprint (AAAA-MM-DD)
- `--end-date`: Fim do sprint (AAAA-MM-DD)
- `--capacity`: Capacidade total da equipe em story points ou horas
- `--team-members`: Códigos de recursos separados por vírgula

### Listar Sprints

```bash
# Listar todos os sprints
ttr agile sprint list

# Listar sprints para um projeto
ttr agile sprint list --project PROD-001
```

### Status do Sprint

```bash
# Verificar status do sprint
ttr agile sprint show --sprint-id "Sprint 1"

# Status detalhado com métricas
ttr agile sprint show --sprint-id "Sprint 1"
```

### Adicionar Tarefa ao Sprint

```bash
# Adicionar tarefa ao sprint
ttr agile sprint add-task \
  --sprint-id "Sprint 1" \
  --task-id "TASK-001"
```

## Gerenciamento Kanban

### Criar Quadro Kanban

Quadros Kanban são criados automaticamente quando você configura um projeto. Tarefas fluem automaticamente através das colunas com base em seu status.

### Visualizar Quadro Kanban

```bash
# Visualizar quadro kanban para um projeto
ttr agile kanban show --board-id PROD-001

# Visualizar com filtros (se disponível)
```

### Atualizar Status da Tarefa (Move Card)

```bash
# Mover tarefa para "Em Progresso"
ttr update task --code "TASK-001" --project "PROD-001" \
  --company "AGILE" --description "Status: Em Progresso"

# Ou editar YAML da tarefa diretamente para alterar campo de status
```

## Gráficos Burndown

### Gerar Gráfico Burndown

```bash
# Gerar burndown para um sprint
ttr agile burndown generate \
  --sprint-id "Sprint 1" \
  --format json

# Gerar com pontos de dados do gráfico
ttr agile burndown generate \
  --sprint-id "Sprint 1" \
  --format json
```

### Saúde do Sprint

```bash
# Verificar saúde do sprint
ttr agile burndown health --sprint-id "Sprint 1"
```

### Prever Conclusão do Sprint

```bash
# Prever quando o sprint será concluído
ttr agile burndown predict --sprint-id "Sprint 1"
```

## Rastreamento de Velocidade

### Calcular Velocidade

```bash
# Calcular velocidade da equipe
ttr agile velocity show --team-id "PROD-001"

# Mostrar tendência de velocidade
ttr agile velocity trend --team-id "PROD-001"
```

### Relatório de Velocidade

```bash
# Gerar relatório de velocidade
ttr agile velocity report \
  --team-id "PROD-001" \
  --format html

# Relatório inclui:
# - Tendências de velocidade
# - Desempenho da equipe
# - Previsões
```

## Fluxo de Trabalho Agile Completo

### Planejamento de Sprint

```bash
#!/bin/bash
# planejamento-sprint.sh

SPRINT_NAME="Sprint 2"
PROJECT="PROD-001"
START="2025-02-17"
END="2025-02-28"

# 1. Criar sprint
ttr agile sprint create \
  --name "$SPRINT_NAME" \
  --project "$PROJECT" \
  --start-date "$START" \
  --end-date "$END" \
  --capacity 80 \
  --team-members "DEV-001,DEV-002"

# 2. Criar tarefas do sprint
ttr create task --name "Autenticação de Usuário" --code "TASK-010" \
  --project "$PROJECT" --company "AGILE" \
  --start-date "$START" --due-date "$END" \
  --assigned-resources "DEV-001"

ttr create task --name "Integração de Pagamento" --code "TASK-011" \
  --project "$PROJECT" --company "AGILE" \
  --start-date "$START" --due-date "$END" \
  --assigned-resources "DEV-002"

# 3. Vincular tarefas se necessário
ttr link tasks --predecessor "TASK-010" --successor "TASK-011"

# 4. Gerar relatório do sprint
ttr agile report sprint --sprint-id "$SPRINT_NAME" --format html --output sprint-plan.html
```

### Preparação para Daily Standup

```bash
#!/bin/bash
# daily-standup.sh

# Obter tarefas em progresso
echo "=== Tarefas Em Progresso ==="
ttr query --entity-type task \
  --query "status=in_progress AND assigned_resources CONTAINS 'DEV-001'"

# Obter tarefas devidas hoje
echo "=== Tarefas Devidas Hoje ==="
TODAY=$(date +%Y-%m-%d)
ttr query --entity-type task \
  --query "due_date=$TODAY"

# Obter tarefas bloqueadas
echo "=== Tarefas Bloqueadas ==="
ttr query --entity-type task \
  --query "status=blocked"
```

### Revisão de Sprint

```bash
#!/bin/bash
# revisao-sprint.sh

SPRINT="Sprint 1"
PROJECT="PROD-001"

# 1. Métricas do sprint
echo "=== Métricas do Sprint ==="
ttr agile sprint show --sprint-id "$SPRINT"

# 2. Gráfico burndown
echo "=== Gerando Burndown ==="
ttr agile burndown generate --sprint-id "$SPRINT" --format json

# 3. Tarefas concluídas
echo "=== Tarefas Concluídas ==="
ttr query --entity-type task \
  --query "project=$PROJECT AND status=completed AND due_date>=2025-02-03 AND due_date<=2025-02-14"

# 4. Relatório do sprint
ttr agile report sprint --sprint-id "$SPRINT" --format html --output sprint-review.html
```

### Retrospectiva de Sprint

```bash
# Gerar velocidade para planejar próximo sprint
ttr agile velocity show --team-id PROD-001

# Gerar relatório agile abrangente
ttr agile report dashboard \
  --project PROD-001 \
  --format html \
  --output relatorio-retrospectiva.html
```

## Fluxo de Trabalho Kanban

### Configuração do Kanban

```bash
# 1. Criar projeto
ttr create project --name "Quadro Kanban" --code "KANBAN-001" \
  --company "AGILE" --start-date "2025-02-01" --end-date "2025-12-31"

# 2. Criar tarefas com diferentes status
ttr create task --name "Item do Backlog 1" --code "TASK-K1" \
  --project "KANBAN-001" --company "AGILE" \
  --start-date "2025-02-01" --due-date "2025-02-28"
# Status será "todo" por padrão

# 3. Visualizar quadro kanban
ttr agile kanban show --board-id KANBAN-001
```

### Mover Cards (Atualizações de Status de Tarefa)

```bash
# Mover para "Em Progresso"
ttr update task --code "TASK-K1" --project "KANBAN-001" \
  --company "AGILE" --description "Movendo para em progresso"

# Mover para "Revisão" (atualizar status da tarefa via YAML ou descrição)

# Mover para "Concluído"
ttr update task --code "TASK-K1" --project "KANBAN-001" \
  --company "AGILE" --description "Concluído"
```

### Limites WIP

```bash
# Definir limite WIP para um recurso
ttr wip set \
  --resource "DEV-001" \
  --max-tasks 3

# Verificar status WIP
ttr wip status --resource "DEV-001"

# Listar todos os limites WIP
ttr wip list

# Desabilitar limite WIP
ttr wip disable --resource "DEV-001"
```

## Relatórios Agile

### Relatório de Sprint

```bash
# Gerar relatório de sprint
ttr agile report sprint \
  --sprint-id "Sprint 1" \
  --format html \
  --output sprint-1-report.html

# Relatório inclui:
# - Visão geral do sprint
# - Concluído vs planejado
# - Gráfico burndown
# - Velocidade da equipe
# - Divisão de tarefas
```

### Relatório de Velocidade

```bash
# Tendências de velocidade
ttr agile velocity report \
  --team-id "PROD-001" \
  --format html \
  --output relatorio-velocidade.html
```

### Relatório Agile Abrangente

```bash
# Relatório agile completo
ttr agile report dashboard \
  --project "PROD-001" \
  --format html \
  --output relatorio-agile.html

# Inclui:
# - Resumo de todos os sprints
# - Tendências de velocidade
# - Gráficos burndown
# - Métricas Kanban
# - Desempenho da equipe
```

## Melhores Práticas para Agile

### Planejamento de Sprint

1. **Planejamento de Capacidade**
   ```bash
   # Calcular capacidade da equipe
   ttr agile sprint create --capacity 80 \
     --team-members "DEV-001,DEV-002"
   ```

2. **Dimensionamento de Tarefas**
   - Use tamanhos de tarefa consistentes
   - Quebre tarefas grandes
   - Estime em horas ou story points

3. **Dependências**
   ```bash
   # Vincular tarefas dependentes antes do sprint começar
   ttr link tasks --predecessor "TASK-001" --successor "TASK-002"
   ```

### Daily Standups

1. **Verificação Rápida de Status**
   ```bash
   # Obter minhas tarefas
   ttr query --entity-type task \
     --query "assigned_resources CONTAINS 'DEV-001' AND status!=completed"
   ```

2. **Bloqueios**
   ```bash
   # Encontrar tarefas bloqueadas
   ttr query --entity-type task --query "status=blocked"
   ```

### Execução de Sprint

1. **Atualizar Status de Tarefa Regularmente**
   ```bash
   ttr update task --code "TASK-001" \
     --project "PROD-001" --company "AGILE" \
     --description "50% completo - backend concluído"
   ```

2. **Acompanhar Progresso**
   ```bash
   # Verificação diária de burndown
   ttr agile burndown generate --sprint-id "Sprint 1"
   ```

3. **Respeitar Limites WIP**
   ```bash
   # Verificar antes de assumir nova tarefa
   ttr wip status --resource "DEV-001"
   ```

### Revisão e Retrospectiva de Sprint

1. **Coleta de Métricas**
   ```bash
   ttr agile sprint show --sprint-id "Sprint 1"
   ttr agile velocity show --team-id "PROD-001"
   ```

2. **Gerar Relatórios**
   ```bash
   ttr agile report sprint --sprint-id "Sprint 1"
   ttr agile report dashboard --project "PROD-001"
   ```

## Exemplo: Sprint de Duas Semanas

```bash
#!/bin/bash
# exemplo-sprint-duas-semanas.sh

COMPANY="AGILE"
PROJECT="PROD-001"
SPRINT="Sprint 3"
START="2025-03-03"
END="2025-03-14"

# Configurar Sprint
ttr agile sprint create \
  --name "$SPRINT" \
  --project "$PROJECT" \
  --start-date "$START" \
  --end-date "$END" \
  --capacity 80 \
  --team-members "DEV-001,DEV-002"

# Itens do Backlog do Sprint
ttr create task --name "Implementar Login" --code "TASK-020" \
  --project "$PROJECT" --company "$COMPANY" \
  --start-date "$START" --due-date "$END" \
  --assigned-resources "DEV-001" \
  --description "Login de usuário com OAuth2"

ttr create task --name "Página de Perfil" --code "TASK-021" \
  --project "$PROJECT" --company "$COMPANY" \
  --start-date "$START" --due-date "$END" \
  --assigned-resources "DEV-002" \
  --description "Gerenciamento de perfil de usuário"

ttr create task --name "Página de Configurações" --code "TASK-022" \
  --project "$PROJECT" --company "$COMPANY" \
  --start-date "$START" --due-date "$END" \
  --assigned-resources "DEV-001" \
  --description "Configurações e preferências do usuário"

# Vincular dependências
ttr link tasks --predecessor "TASK-020" --successor "TASK-021"
ttr link tasks --predecessor "TASK-020" --successor "TASK-022"

# Verificações diárias (executar isso diariamente)
ttr agile sprint show --sprint-id "$SPRINT"
ttr agile burndown generate --sprint-id "$SPRINT"

# Fim do sprint
ttr agile sprint show --sprint-id "$SPRINT"
ttr agile report sprint --sprint-id "$SPRINT" --format html --output sprint-3-report.html
```

## Integração com Outros Recursos

### CPM e Agile

```bash
# Calcular caminho crítico para tarefas do sprint
ttr schedule cpm --project PROD-001

# Nivelamento de recursos para sprint
ttr schedule level-resources --project PROD-001
```

### Relatórios e Agile

```bash
# Gerar relatório de tarefas filtrado por sprint
ttr report generate --type task \
  --filter "project=PROD-001" \
  --format html \
  --output tarefas-sprint.html
```

### Consultas e Agile

```bash
# Encontrar tarefas do sprint
ttr query --entity-type task \
  --query "project=PROD-001 AND due_date>=2025-03-03 AND due_date<=2025-03-14"

# Encontrar tarefas atribuídas a mim
ttr query --entity-type task \
  --query "assigned_resources CONTAINS 'DEV-001' AND status!=completed"
```

## Documentação Relacionada

- [Tutorial de Comandos Básicos](tutorial-comandos-basicos-PT) - Comece aqui
- [Tutorial Completo](tutorial-completo-PT) - Guia abrangente
- [Guia Agile](agile-guide-PT) - Recursos detalhados de Agile
- [Guia WIP](wip-guide-PT) - Limites de Trabalho Em Progresso
- [Guia de Relatórios](report-guide-PT) - Gerando relatórios

---

**Versão:** v0.7.0  
**Última Atualização:** 2025-01-31  
**Dificuldade:** Intermediário



---

[← Voltar para Home](Home-PT) | [English Documentation](Agile-Tutorial-EN)
