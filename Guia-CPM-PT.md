## Método do Caminho Crítico (CPM)

Este documento explica como o CPM é calculado no TaskTaskRevolution e como usá-lo via CLI.

### Conceitos

- **Early Start (ES)**: Data mais cedo que uma tarefa pode começar considerando predecessores.
- **Early Finish (EF)**: ES + duração da tarefa.
- **Late Finish (LF)**: Data mais tardia que uma tarefa pode terminar sem atrasar o projeto.
- **Late Start (LS)**: LF - duração da tarefa.
- **Total Float**: Tempo que uma tarefa pode escorregar sem impactar o final do projeto (LF - EF ou LS - ES).
- **Free Float**: Tempo que uma tarefa pode escorregar sem atrasar qualquer sucessor imediato (min(ES sucessores) - EF).
- **Tarefa Crítica**: Tarefa com total float = 0.

### Comportamento do Motor

- O forward pass calcula start/end; ES/EF são registrados a partir dessas datas.
- O backward pass calcula LS/LF e total/free float usando sucessores e o final do projeto.
- O caminho crítico é derivado de tarefas com total float zero.

### Fontes de Dados

- Dependências são lidas de `.ttr/dependencies.yaml` (gerenciadas por comandos `ttr task link`).
- Tipos de dependência suportados: FS, SS, FF, SF. Lag/lead são respeitados.

### Uso via CLI

Executar um resumo de dependências incluindo dados CPM (tabela):

```bash
ttr task dependency summary --cpm
```

Saída JSON em vez de tabela:

```bash
ttr task dependency summary --cpm --format json
```

Aplicar restrições temporárias de data durante o relatório:

### Alternativa: comando schedule

Você também pode executar CPM do namespace schedule:

```bash
# Tabela
ttr schedule critical-path --project PROJ-1 --format table

# JSON
ttr schedule critical-path --project PROJ-1 --format json

# Agendamento automático
ttr schedule auto --project PROJ-1 --format table
ttr schedule auto --project PROJ-1 --format json

# Nivelamento de recursos (ingênuo, limita paralelismo)
ttr schedule level-resources --project PROJ-1 --max-parallel 1 --format table
ttr schedule level-resources --project PROJ-1 --max-parallel 1 --prefer-shortest --prefer-low-successors --format json

# Limitar deslocamentos por tarefa (previne atraso excessivo em tarefas individuais)
ttr schedule level-resources --project PROJ-1 --max-parallel 1 --max-shift-per-task 5 --format table
```

```bash
# Não antes de (por tarefa)
ttr task dependency summary --cpm --no-earlier-than TASK-1=2025-01-10 --no-earlier-than TASK-3=2025-01-12

# Não depois de (por tarefa)
ttr task dependency summary --cpm --no-later-than TASK-5=2025-02-01

# Combinar ambos
ttr task dependency summary --cpm \
  --no-earlier-than TASK-1=2025-01-10 \
  --no-later-than TASK-5=2025-02-01
```

Saída de exemplo:

```
Dependency Graph Summary:
  - Total Tasks: 5
  - Total Dependencies: 4
  - Active Dependencies: 4
  - Ready Tasks: 1
  - Has Cycles: false

Critical path:
  TASK-1 → TASK-3 → TASK-5

CPM (ES/EF/LS/LF, Float, Critical):
  Task | ES | EF | LS | LF | Total Float (d) | Critical
  TASK-1 | 2025-01-01 | 2025-01-05 | 2025-01-01 | 2025-01-05 | 0 | yes
  TASK-2 | 2025-01-01 | 2025-01-03 | 2025-01-05 | 2025-01-07 | 2 | no
  ...

CPM Critical path:
  TASK-1 → TASK-3 → TASK-5
```

### Opções de Nivelamento de Recursos

O comando `level-resources` implementa um algoritmo heurístico ingênuo que desloca tarefas não-críticas para reduzir a concorrência máxima. Flags disponíveis:

- `--max-parallel <N>`: Máximo de tarefas concorrentes permitidas (padrão: 1)
- `--prefer-shortest`: Preferir mover tarefas de menor duração quando múltiplos candidatos existem
- `--prefer-low-successors`: Preferir mover tarefas com menos sucessores (reduz efeitos cascata)
- `--max-shift-per-task <N>`: Máximo de dias que uma única tarefa pode ser deslocada (0 = ilimitado, padrão: 0)

O algoritmo:
1. Identifica dias de concorrência máxima
2. Seleciona tarefas não-críticas nesses dias usando heurísticas (float, duração, sucessores, deslocamentos existentes)
3. Desloca tarefas um dia por vez, respeitando restrições `late_finish`
4. Para quando concorrência ≤ max_parallel ou não há mais movimentos possíveis

A saída inclui:
- Métricas de concorrência (antes/depois, movimentos)
- Resumo de deslocamentos de tarefas (top 10 em formato tabela, todos em JSON)

### Notas e limitações

- Atualmente o resumo imprime uma tabela em stdout; saída JSON pode ser adicionada depois.
- Se nenhuma duração estiver disponível nas tarefas, o motor usa duração padrão de `CalculationConfig`.
- O CPM opera no grafo em memória construído a partir do arquivo de dependências simples; se você mantém metadados avançados de tarefas em outro lugar, integre quando disponível.
- Restrições fornecidas via CLI são transitórias (apenas para a sessão do relatório) e não são persistidas.
- O nivelamento de recursos é baseado em heurísticas e não garante soluções ótimas.

