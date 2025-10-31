# Guia Agile

Este guia explica como usar metodologias ágeis (Scrum e Kanban) no TaskTaskRevolution usando o comando `ttr agile`.

> **Documentação Relacionada:**
> - [Guia WIP](./wip-guide.md) - Limites de Work In Progress
> - [Gestão de Tarefas](./task-management.md) - Gerenciando tarefas
> - [Gestão de Recursos](./resource-management.md) - Gerenciando recursos

## Visão Geral

O sistema Agile no TaskTaskRevolution fornece suporte abrangente para metodologias Scrum e Kanban, incluindo:
- Gerenciamento de sprints
- Gerenciamento de quadros Kanban
- Geração de gráficos de burndown
- Rastreamento de velocidade
- Relatórios e dashboards ágeis

## Gerenciamento de Sprints

### Criando um Sprint

Criar um novo sprint para um projeto:

```bash
# Criar um novo sprint
ttr agile sprint create \
  --name "Sprint 1" \
  --project WEB-APP \
  --start-date "2024-01-01" \
  --end-date "2024-01-14" \
  --capacity 80 \
  --team-members "DEV-001,DEV-002,DEV-003"
```

**Parâmetros:**
- `--name`: Nome do sprint
- `--project`: Código do projeto
- `--start-date`: Data de início do sprint (YYYY-MM-DD)
- `--end-date`: Data de término do sprint (YYYY-MM-DD)
- `--capacity`: Capacidade do sprint em story points (opcional)
- `--team-members`: Lista de códigos de recursos separados por vírgula (opcional)

### Iniciando um Sprint

Iniciar um sprint existente:

```bash
# Iniciar um sprint
ttr agile sprint start --sprint-id SPRINT-001
```

### Completando um Sprint

Marcar um sprint como concluído:

```bash
# Completar um sprint
ttr agile sprint complete --sprint-id SPRINT-001
```

### Listando Sprints

Listar todos os sprints de um projeto:

```bash
# Listar todos os sprints
ttr agile sprint list

# Listar sprints de um projeto específico
ttr agile sprint list --project WEB-APP

# Listar sprints por status
ttr agile sprint list --status Active
```

### Mostrando Detalhes do Sprint

Visualizar informações detalhadas sobre um sprint:

```bash
# Mostrar detalhes do sprint
ttr agile sprint show --sprint-id SPRINT-001
```

### Gerenciando Objetivos do Sprint

Adicionar objetivos a um sprint:

```bash
# Adicionar um objetivo ao sprint
ttr agile sprint add-goal \
  --sprint-id SPRINT-001 \
  --goal "Completar módulo de autenticação"
```

### Adicionando Tarefas ao Sprint

Adicionar tarefas a um sprint:

```bash
# Adicionar uma tarefa ao sprint
ttr agile sprint add-task \
  --sprint-id SPRINT-001 \
  --task-id TASK-001
```

## Gerenciamento de Quadro Kanban

### Criando um Quadro Kanban

Criar um novo quadro Kanban para um projeto:

```bash
# Criar um quadro Kanban
ttr agile kanban create \
  --name "Development Board" \
  --project WEB-APP \
  --default
```

**Parâmetros:**
- `--name`: Nome do quadro
- `--project`: Código do projeto
- `--default`: Definir como quadro padrão do projeto (opcional)

### Listando Quadros Kanban

Listar todos os quadros Kanban:

```bash
# Listar todos os quadros
ttr agile kanban list

# Listar quadros de um projeto específico
ttr agile kanban list --project WEB-APP
```

### Mostrando Detalhes do Quadro

Visualizar informações detalhadas sobre um quadro Kanban:

```bash
# Mostrar detalhes do quadro
ttr agile kanban show --board-id BOARD-001
```

### Movendo Tarefas Entre Colunas

Mover tarefas entre colunas do Kanban:

```bash
# Mover tarefa de "To Do" para "In Progress"
ttr agile kanban move-task \
  --board-id BOARD-001 \
  --task-id TASK-001 \
  --from "To Do" \
  --to "In Progress"
```

### Definindo Limites WIP

Definir limites de Work In Progress (WIP) para uma coluna Kanban:

```bash
# Definir limite WIP de 5 para coluna "In Progress"
ttr agile kanban set-wip-limit \
  --board-id BOARD-001 \
  --column-id "In Progress" \
  --limit 5
```

## Gráficos de Burndown

### Gerando Gráficos de Burndown

Gerar um gráfico de burndown para um sprint:

```bash
# Gerar gráfico de burndown em formato JSON
ttr agile burndown generate \
  --sprint-id SPRINT-001 \
  --format json

# Gerar em formato CSV
ttr agile burndown generate \
  --sprint-id SPRINT-001 \
  --format csv \
  --output burndown.csv
```

### Saúde do Sprint

Verificar métricas de saúde do sprint:

```bash
# Mostrar saúde do sprint
ttr agile burndown health --sprint-id SPRINT-001
```

**Métricas incluídas:**
- Story points restantes
- Taxa de conclusão
- Tendência de velocidade
- Porcentagem de conclusão de objetivos

### Predizendo Conclusão do Sprint

Predizer se o sprint será concluído no prazo:

```bash
# Predizer conclusão do sprint
ttr agile burndown predict --sprint-id SPRINT-001
```

## Rastreamento de Velocidade

### Mostrando Velocidade da Equipe

Visualizar velocidade da equipe:

```bash
# Mostrar velocidade da equipe
ttr agile velocity show --team-id TEAM-001
```

### Gerando Relatórios de Velocidade

Gerar relatórios de velocidade:

```bash
# Gerar relatório de velocidade em formato JSON
ttr agile velocity report \
  --team-id TEAM-001 \
  --format json

# Gerar em formato CSV
ttr agile velocity report \
  --team-id TEAM-001 \
  --format csv \
  --output velocity.csv
```

### Tendências de Velocidade

Visualizar tendências de velocidade ao longo do tempo:

```bash
# Mostrar tendência de velocidade
ttr agile velocity trend --team-id TEAM-001
```

### Analisando Padrões de Velocidade

Analisar padrões de velocidade:

```bash
# Analisar padrões de velocidade
ttr agile velocity analyze --team-id TEAM-001
```

**Análise inclui:**
- Estabilidade da velocidade
- Padrões de tendência
- Detecção de anomalias
- Recomendações

## Relatórios Ágeis

### Relatórios de Sprint

Gerar relatórios de sprint:

```bash
# Gerar relatório de sprint
ttr agile report sprint \
  --sprint-id SPRINT-001 \
  --format json \
  --output sprint-report.json
```

### Relatórios de Velocidade

Gerar relatórios de velocidade:

```bash
# Gerar relatório de velocidade
ttr agile report velocity \
  --team-id TEAM-001 \
  --format json \
  --output velocity-report.json
```

### Relatórios Kanban

Gerar relatórios de quadro Kanban:

```bash
# Gerar relatório Kanban
ttr agile report kanban \
  --board-id BOARD-001 \
  --format json \
  --output kanban-report.json
```

### Dashboard Agile

Gerar dashboard abrangente agile:

```bash
# Gerar dashboard para todos os projetos
ttr agile report dashboard --format json

# Gerar dashboard para projeto específico
ttr agile report dashboard \
  --project WEB-APP \
  --format json \
  --output dashboard.json
```

## Fluxo de Trabalho do Sprint

### Fluxo Completo de Sprint

```bash
# 1. Criar sprint
ttr agile sprint create \
  --name "Sprint 1" \
  --project WEB-APP \
  --start-date "2024-01-01" \
  --end-date "2024-01-14"

# 2. Adicionar objetivos
ttr agile sprint add-goal --sprint-id SPRINT-001 --goal "Completar funcionalidade de login"
ttr agile sprint add-goal --sprint-id SPRINT-001 --goal "Implementar endpoints da API"

# 3. Adicionar tarefas
ttr agile sprint add-task --sprint-id SPRINT-001 --task-id TASK-001
ttr agile sprint add-task --sprint-id SPRINT-001 --task-id TASK-002

# 4. Iniciar sprint
ttr agile sprint start --sprint-id SPRINT-001

# 5. Monitorar progresso
ttr agile burndown health --sprint-id SPRINT-001

# 6. Gerar gráfico de burndown
ttr agile burndown generate --sprint-id SPRINT-001 --format json

# 7. Completar sprint
ttr agile sprint complete --sprint-id SPRINT-001
```

## Fluxo de Trabalho Kanban

### Fluxo Completo Kanban

```bash
# 1. Criar quadro Kanban
ttr agile kanban create \
  --name "Development Board" \
  --project WEB-APP \
  --default

# 2. Definir limites WIP
ttr agile kanban set-wip-limit \
  --board-id BOARD-001 \
  --column-id "In Progress" \
  --limit 5

ttr agile kanban set-wip-limit \
  --board-id BOARD-001 \
  --column-id "Review" \
  --limit 3

# 3. Mover tarefas através do fluxo de trabalho
ttr agile kanban move-task \
  --board-id BOARD-001 \
  --task-id TASK-001 \
  --from "To Do" \
  --to "In Progress"

# 4. Gerar relatório Kanban
ttr agile report kanban \
  --board-id BOARD-001 \
  --format json
```

## Melhores Práticas

### Gerenciamento de Sprint
1. **Planejar Capacidade Cuidadosamente**: Definir capacidade realista do sprint baseada na velocidade da equipe
2. **Definir Objetivos Claros**: Usar objetivos do sprint para focar esforços da equipe
3. **Monitoramento Regular**: Verificar saúde do sprint regularmente durante o sprint
4. **Adaptar Durante o Sprint**: Ajustar escopo se necessário baseado no progresso
5. **Usar Gráficos de Burndown**: Monitorar progresso diário com gráficos de burndown

### Kanban
1. **Definir Limites WIP Apropriados**: Balancear throughput e gerenciamento de fila
2. **Visualizar Fluxo de Trabalho**: Usar quadros Kanban para visualizar fluxo de tarefas
3. **Monitorar Fluxo**: Rastrear tempo que tarefas passam em cada coluna
4. **Otimizar Colunas**: Ajustar colunas baseado no fluxo de trabalho da equipe
5. **Revisões Regulares**: Revisar e otimizar configuração do quadro regularmente

### Rastreamento de Velocidade
1. **Rastrear Consistentemente**: Rastrear velocidade em todos os sprints
2. **Analisar Tendências**: Usar tendências de velocidade para identificar padrões
3. **Considerar Contexto**: Considerar contexto ao analisar velocidade
4. **Usar para Planejamento**: Usar velocidade histórica para planejamento de sprint
5. **Melhorar Previsibilidade**: Trabalhar para estabilizar velocidade ao longo do tempo

## Troubleshooting

### Problemas Comuns

**Sprint não encontrado:**
- Verificar ID do sprint está correto
- Verificar sprint existe no projeto
- Garantir código do projeto é válido

**Não é possível adicionar tarefa ao sprint:**
- Verificar tarefa existe
- Verificar tarefa não está já em outro sprint
- Garantir tarefa está no mesmo projeto

**Limite WIP excedido:**
- Verificar status WIP atual
- Mover tarefas para outras colunas
- Ajustar limites WIP se necessário

**Dados de velocidade faltando:**
- Garantir sprints estão completos
- Verificar dados do sprint incluem story points
- Verificar atribuições de equipe estão corretas

## Exemplos

### Configurando Projeto Agile

```bash
# 1. Criar projeto
ttr create project --name "Web App" --code WEB-APP --company TECH-001

# 2. Criar quadro Kanban
ttr agile kanban create --name "Main Board" --project WEB-APP --default

# 3. Criar primeiro sprint
ttr agile sprint create \
  --name "Sprint 1" \
  --project WEB-APP \
  --start-date "2024-01-01" \
  --end-date "2024-01-14" \
  --capacity 40

# 4. Adicionar tarefas ao sprint
ttr agile sprint add-task --sprint-id SPRINT-001 --task-id TASK-001
ttr agile sprint add-task --sprint-id SPRINT-001 --task-id TASK-002

# 5. Iniciar sprint
ttr agile sprint start --sprint-id SPRINT-001
```

### Fluxo de Trabalho de Daily Standup

```bash
# Verificar saúde do sprint
ttr agile burndown health --sprint-id SPRINT-001

# Visualizar gráfico de burndown
ttr agile burndown generate --sprint-id SPRINT-001 --format json

# Mover tarefas no quadro Kanban
ttr agile kanban move-task \
  --board-id BOARD-001 \
  --task-id TASK-001 \
  --from "In Progress" \
  --to "Review"
```

### Revisão de Sprint

```bash
# Gerar relatório de sprint
ttr agile report sprint \
  --sprint-id SPRINT-001 \
  --format json \
  --output sprint-review.json

# Completar sprint
ttr agile sprint complete --sprint-id SPRINT-001

# Visualizar velocidade da equipe
ttr agile velocity show --team-id TEAM-001
```

---

**Veja Também:**
- [Guia WIP](./wip-guide.md) - Gerenciando limites de Work In Progress
- [Gestão de Tarefas](./task-management.md) - Gerenciando tarefas
- [Guia de Relatórios](./report-guide.md) - Gerando relatórios

