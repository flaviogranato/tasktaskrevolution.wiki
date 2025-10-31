# Guia de Work In Progress (WIP)

Este guia explica como gerenciar limites de Work In Progress no TaskTaskRevolution usando o comando `ttr wip`.

> **Documentação Relacionada:**
> - [Gestão de Recursos](./resource-management.md) - Gerenciando recursos
> - [Guia Agile](./agile-guide.md) - Limites WIP no Kanban
> - [Gestão de Tarefas](./task-management.md) - Atribuições de tarefas

## Visão Geral

Limites de Work In Progress (WIP) ajudam a prevenir sobrecarga de recursos e melhorar eficiência do fluxo de trabalho limitando o número de tarefas e projetos concorrentes que um recurso pode lidar simultaneamente.

O sistema WIP no TaskTaskRevolution fornece:
- Limites WIP no nível de recurso
- Validação automática durante atribuição de tarefas
- Monitoramento de status WIP
- Detecção e prevenção de conflitos

## Definindo Limites WIP

### Limites WIP Básicos

Definir limites WIP para um recurso:

```bash
# Definir limites WIP para um recurso
ttr wip set \
  --resource DEV-001 \
  --max-tasks 5 \
  --max-projects 3 \
  --max-allocation 80
```

**Parâmetros:**
- `--resource`: Código do recurso
- `--max-tasks`: Máximo de tarefas concorrentes (padrão: 5)
- `--max-projects`: Máximo de projetos concorrentes (padrão: 3)
- `--max-allocation`: Porcentagem máxima de alocação (padrão: 100)

### Exemplo: Definindo Limites Conservadores

```bash
# Limites conservadores para desenvolvedor júnior
ttr wip set \
  --resource JUNIOR-DEV-001 \
  --max-tasks 3 \
  --max-projects 1 \
  --max-allocation 75
```

### Exemplo: Definindo Limites Agressivos

```bash
# Limites maiores para desenvolvedor sênior
ttr wip set \
  --resource SENIOR-DEV-001 \
  --max-tasks 8 \
  --max-projects 4 \
  --max-allocation 100
```

## Verificando Status WIP

### Status de Recurso Individual

Verificar status WIP para um recurso específico:

```bash
# Verificar status WIP
ttr wip status --resource DEV-001
```

**Saída inclui:**
- Tarefas ativas atuais
- Porcentagem de alocação atual
- Configuração de limites WIP
- Status WIP (Within Limits, Approaching Limit, Exceeded)

### Listando Todos os Recursos

Listar status WIP para todos os recursos:

```bash
# Listar todos os recursos com status WIP
ttr wip list

# Mostrar apenas recursos com limites WIP habilitados
ttr wip list --enabled-only

# Filtrar por status
ttr wip list --status "Within Limits"
```

## Valores de Status WIP

Status WIP pode ser um dos:

- **Within Limits**: Recurso está abaixo de todos os limites WIP
- **Approaching Limit**: Recurso está próximo de um limite (80-95% do limite)
- **Exceeded**: Recurso excedeu um ou mais limites

## Como Funcionam os Limites WIP

### Durante Atribuição de Tarefas

Ao atribuir uma tarefa a um recurso, o sistema verifica automaticamente:

1. **Limite de Tarefas**: Tarefas ativas atuais < máximo de tarefas concorrentes
2. **Limite de Projetos**: Projetos ativos atuais < máximo de projetos concorrentes
3. **Limite de Alocação**: Alocação atual + nova alocação ≤ porcentagem máxima de alocação

```bash
# Isso falhará se limites WIP forem excedidos:
ttr task assign-resource \
  --task TASK-001 \
  --resource DEV-001 \
  --project WEB-APP \
  --company TECH-001
# Erro: WIP limits exceeded: Resource has reached maximum concurrent tasks limit (5)
```

### Validação Automática

Limites WIP são automaticamente validados quando:
- Atribuindo recursos a tarefas
- Atualizando atribuições de tarefas
- Criando novas atribuições de tarefas

## Desabilitando Limites WIP

Desabilitar limites WIP para um recurso:

```bash
# Desabilitar limites WIP
ttr wip disable --resource DEV-001
```

**Nota:** Desabilitar limites WIP remove todas as restrições, permitindo atribuições ilimitadas de tarefas. Use com cautela.

## Configuração de Limites WIP

### Entendendo Limites

**Max Tasks**: Número máximo de tarefas ativas concorrentes que um recurso pode lidar.

```bash
# Desenvolvedor pode trabalhar em máximo 5 tarefas simultaneamente
ttr wip set --resource DEV-001 --max-tasks 5
```

**Max Projects**: Número máximo de projetos concorrentes aos quais um recurso pode ser atribuído.

```bash
# Desenvolvedor pode trabalhar em máximo 3 projetos simultaneamente
ttr wip set --resource DEV-001 --max-projects 3
```

**Max Allocation**: Porcentagem máxima de alocação total em todas as atribuições.

```bash
# Alocação total do desenvolvedor não pode exceder 80%
ttr wip set --resource DEV-001 --max-allocation 80
```

## Integração com Atribuição de Tarefas

### Verificação Automática de WIP

Limites WIP são automaticamente verificados durante atribuição de tarefas:

```bash
# Tentando atribuir tarefa
ttr task assign-resource \
  --task TASK-001 \
  --resource DEV-001 \
  --project WEB-APP \
  --company TECH-001

# Se limites WIP excedidos:
# Erro: WIP limits exceeded: Resource has reached maximum concurrent tasks limit (5). Current active tasks: 5
```

### Verificando Antes da Atribuição

Verificar status WIP antes de atribuir tarefas:

```bash
# Verificar se recurso pode assumir mais tarefas
ttr wip status --resource DEV-001

# Saída mostra:
# WIP Status: Approaching Limit
# Active Tasks: 4/5
# Current Allocation: 75%
```

## Melhores Práticas

### Definindo Limites Apropriados

1. **Começar Conservador**: Começar com limites menores e aumentar conforme necessário
2. **Considerar Experiência**: Recursos seniores podem lidar com limites maiores
3. **Considerar Troca de Contexto**: Limites menores reduzem overhead de troca de contexto
4. **Monitorar e Ajustar**: Revisar e ajustar limites regularmente baseado em performance
5. **Padrões da Equipe**: Considerar padrões em toda a equipe para consistência

### Monitorando Status WIP

1. **Verificações Regulares**: Verificar status WIP regularmente, especialmente antes de atribuições
2. **Visualizações de Dashboard**: Usar `ttr wip list` para visão geral da equipe
3. **Filtros de Status**: Usar filtros de status para identificar recursos na capacidade máxima
4. **Gerenciamento Proativo**: Abordar limites próximos antes de serem excedidos

### Lidando com Conflitos WIP

1. **Revisar Atribuições**: Revisar atribuições atuais quando limites são excedidos
2. **Priorizar Tarefas**: Completar ou pausar tarefas de menor prioridade
3. **Realocar Trabalho**: Redistribuir tarefas para outros recursos
4. **Ajustar Limites**: Ajustar temporariamente limites se necessidades de negócio exigirem

## Troubleshooting

### Problemas Comuns

**Erro de limites WIP excedidos:**
- Verificar status WIP atual: `ttr wip status --resource DEV-001`
- Revisar atribuições de tarefas ativas
- Completar ou cancelar tarefas desnecessárias
- Aumentar limites se apropriado: `ttr wip set --resource DEV-001 --max-tasks 6`

**Recurso não encontrado:**
- Verificar código do recurso está correto
- Verificar recurso existe: `ttr list resources`
- Garantir recurso está no mesmo contexto empresa/projeto

**Limites não sendo aplicados:**
- Verificar limites WIP estão habilitados: `ttr wip status --resource DEV-001`
- Verificar limites estão definidos corretamente: `ttr wip status --resource DEV-001`
- Garantir atribuição de tarefas usa validação WIP

**Cálculo de alocação incorreto:**
- Revisar todas as atribuições de tarefas para o recurso
- Verificar porcentagens de alocação somam corretamente
- Verificar status das tarefas (ativas vs completas)

## Exemplos

### Configurando Limites WIP para Equipe

```bash
# Desenvolvedor Júnior - Limites conservadores
ttr wip set \
  --resource JUNIOR-001 \
  --max-tasks 3 \
  --max-projects 1 \
  --max-allocation 75

# Desenvolvedor Nível Médio - Limites moderados
ttr wip set \
  --resource MID-001 \
  --max-tasks 5 \
  --max-projects 2 \
  --max-allocation 80

# Desenvolvedor Sênior - Limites maiores
ttr wip set \
  --resource SENIOR-001 \
  --max-tasks 8 \
  --max-projects 4 \
  --max-allocation 100
```

### Monitorando Status WIP da Equipe

```bash
# Verificar todos os recursos com limites WIP
ttr wip list --enabled-only

# Verificar recursos próximos aos limites
ttr wip list --status "Approaching Limit"

# Verificar recurso específico
ttr wip status --resource DEV-001
```

### Lidando com Conflitos WIP

```bash
# 1. Verificar status atual
ttr wip status --resource DEV-001
# Saída: Active Tasks: 5/5 (Exceeded)

# 2. Revisar atribuições de tarefas
ttr list tasks --resource DEV-001

# 3. Completar ou cancelar tarefas de menor prioridade
ttr update task --code TASK-005 --status Completed

# 4. Verificar limites agora disponíveis
ttr wip status --resource DEV-001
# Saída: Active Tasks: 4/5 (Within Limits)

# 5. Atribuir nova tarefa
ttr task assign-resource \
  --task TASK-006 \
  --resource DEV-001 \
  --project WEB-APP \
  --company TECH-001
```

### Ajustando Limites Dinamicamente

```bash
# Aumentar limites para período de alta prioridade
ttr wip set \
  --resource DEV-001 \
  --max-tasks 7 \
  --max-projects 4

# Após período, restaurar limites normais
ttr wip set \
  --resource DEV-001 \
  --max-tasks 5 \
  --max-projects 3
```

## Integração com Kanban

Limites WIP podem ser usados com quadros Kanban:

```bash
# Definir limite WIP para coluna Kanban
ttr agile kanban set-wip-limit \
  --board-id BOARD-001 \
  --column-id "In Progress" \
  --limit 5

# Limites WIP no nível de recurso complementam limites no nível de coluna
ttr wip set --resource DEV-001 --max-tasks 5
```

## Uso Avançado

### Gerenciamento Dinâmico de WIP

```bash
# Script para verificar e alertar sobre limites WIP
for resource in $(ttr list resources --format json | jq -r '.[].code'); do
  status=$(ttr wip status --resource $resource | grep "WIP Status" | awk '{print $3}')
  if [ "$status" = "Exceeded" ]; then
    echo "Warning: $resource has exceeded WIP limits"
  fi
done
```

---

**Veja Também:**
- [Gestão de Recursos](./resource-management.md) - Gerenciando recursos
- [Guia Agile](./agile-guide.md) - Kanban e WIP no contexto agile
- [Gestão de Tarefas](./task-management.md) - Atribuição de tarefas e validação WIP

