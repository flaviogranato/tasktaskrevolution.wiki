# Guia de Link e Unlink

Este guia explica como criar e gerenciar dependências de tarefas usando os comandos `ttr link` e `ttr unlink` no TaskTaskRevolution.

> **Documentação Relacionada:**
> - [Guia CPM](./cpm.md) - Cálculos do Método do Caminho Crítico usando dependências
> - [Dependências de Tarefas](./task-dependencies.md) - Entendendo dependências de tarefas
> - [Gestão de Tarefas](#task-management.md) - Guia completo de gestão de tarefas

## Visão Geral

O sistema Link/Unlink permite estabelecer relações entre tarefas, criando dependências que são usadas para:
- Cálculos do Método do Caminho Crítico (CPM)
- Agendamento de projetos
- Ordenação e sequenciamento de tarefas
- Gerenciamento de dependências

As dependências são armazenadas em `.ttr/dependencies.yaml` e podem ser consultadas usando o comando `ttr task dependency summary`.

## Uso Básico

### Vincular Tarefas

Vincular duas tarefas para criar uma dependência:

```bash
# Vincular tarefa TASK-001 para depender de TASK-002
ttr link tasks \
  --from TASK-001 \
  --to TASK-002 \
  --project WEB-APP \
  --company TECH-001
```

**Sintaxe alternativa usando comando task:**
```bash
# Usando subcomando task link
ttr task link \
  --from TASK-001 \
  --to TASK-002 \
  --project WEB-APP \
  --company TECH-001
```

### Desvincular Tarefas

Remover uma dependência entre duas tarefas:

```bash
# Desvincular tarefa TASK-001 de TASK-002
ttr unlink tasks \
  --from TASK-001 \
  --to TASK-002 \
  --project WEB-APP \
  --company TECH-001
```

**Sintaxe alternativa usando comando task:**
```bash
# Usando subcomando task unlink
ttr task unlink \
  --from TASK-001 \
  --to TASK-002 \
  --project WEB-APP \
  --company TECH-001
```

## Tipos de Dependências

TaskTaskRevolution suporta quatro tipos de dependências de tarefas:

### 1. Finish-to-Start (FS)
A tarefa dependente não pode começar até que a tarefa predecessora termine.

```bash
# Tarefa B não pode começar até Tarefa A terminar
ttr link tasks --from TASK-B --to TASK-A --project PROJ-1 --company COMP-1
```

### 2. Start-to-Start (SS)
A tarefa dependente não pode começar até que a tarefa predecessora comece.

```bash
# Tarefa B não pode começar até Tarefa A começar
# (Requer configuração adicional)
```

### 3. Finish-to-Finish (FF)
A tarefa dependente não pode terminar até que a tarefa predecessora termine.

```bash
# Tarefa B não pode terminar até Tarefa A terminar
# (Requer configuração adicional)
```

### 4. Start-to-Finish (SF)
A tarefa dependente não pode terminar até que a tarefa predecessora comece.

```bash
# Tarefa B não pode terminar até Tarefa A começar
# (Requer configuração adicional)
```

**Nota:** Atualmente, o comando link básico cria dependências Finish-to-Start (FS). Tipos avançados de dependências (SS, FF, SF) são configurados diretamente no arquivo dependencies.yaml ou através dos comandos `ttr task dependency`.

## Gerenciamento de Dependências

### Visualizando Dependências

Visualizar todas as dependências de um projeto:

```bash
# Visualizar resumo de dependências incluindo dados CPM
ttr task dependency summary --cpm --project WEB-APP --company TECH-001

# Visualizar dependências como JSON
ttr task dependency summary --format json --project WEB-APP --company TECH-001
```

### Entendendo Direção de Dependência

Ao vincular tarefas:
- `--from TASK-A --to TASK-B` significa "TASK-A depende de TASK-B"
- TASK-A não pode começar até que TASK-B termine (para dependências FS)
- TASK-B é o predecessor, TASK-A é o sucessor

```bash
# Exemplo: Tarefa de login depende de configuração de banco de dados
ttr link tasks \
  --from LOGIN-001 \
  --to DB-SETUP-001 \
  --project WEB-APP \
  --company TECH-001

# Isso significa: LOGIN-001 não pode começar até DB-SETUP-001 terminar
```

## Fluxos de Trabalho Comuns

### Construindo uma Cadeia de Dependências

Criar uma sequência de dependências de tarefas:

```bash
# Passo 1: Configuração de banco de dados deve completar primeiro
ttr link tasks --from API-DEV --to DB-SETUP --project WEB-APP --company TECH-001

# Passo 2: Desenvolvimento de API depende do banco de dados
ttr link tasks --from FRONTEND --to API-DEV --project WEB-APP --company TECH-001

# Passo 3: Frontend depende da API
ttr link tasks --from TESTING --to FRONTEND --project WEB-APP --company TECH-001

# Resultado: DB-SETUP → API-DEV → FRONTEND → TESTING
```

### Gerenciando Trabalho Paralelo

Desvincular tarefas quando paralelização é possível:

```bash
# Inicialmente vinculadas, mas tarefas podem executar em paralelo
ttr unlink tasks \
  --from FEATURE-A \
  --to FEATURE-B \
  --project WEB-APP \
  --company TECH-001
```

### Reordenando Dependências

Para alterar ordem de dependências, desvincular e vincular novamente:

```bash
# Remover dependência antiga
ttr unlink tasks --from TASK-C --to TASK-A --project WEB-APP --company TECH-001

# Criar nova dependência
ttr link tasks --from TASK-C --to TASK-B --project WEB-APP --company TECH-001
```

## Integração com CPM

Dependências criadas com link/unlink são automaticamente usadas pelo Método do Caminho Crítico:

```bash
# Criar dependências
ttr link tasks --from TASK-2 --to TASK-1 --project PROJ-1 --company COMP-1
ttr link tasks --from TASK-3 --to TASK-2 --project PROJ-1 --company COMP-1

# Calcular caminho crítico
ttr schedule critical-path --project PROJ-1 --format table

# O cálculo CPM usa essas dependências para:
# - Calcular datas Early Start/Finish
# - Calcular datas Late Start/Finish
# - Identificar tarefas críticas
# - Calcular float/slack
```

Veja [Guia CPM](./cpm.md) para informações detalhadas sobre cálculos de caminho crítico.

## Arquivos de Dependências

Dependências são armazenadas em `.ttr/dependencies.yaml`:

```yaml
dependencies:
  - from: "TASK-001"
    to: "TASK-002"
    type: "FS"  # Finish-to-Start
    lag: 0      # Lag/lead opcional em dias
  - from: "TASK-003"
    to: "TASK-001"
    type: "FS"
    lag: 2      # 2 dias de lag após TASK-001 terminar
```

**Nota:** Embora você possa editar este arquivo diretamente, usar os comandos `ttr link` e `ttr unlink` é recomendado para garantir consistência e evitar dependências circulares.

## Prevenção de Dependências Circulares

TaskTaskRevolution detecta e previne automaticamente dependências circulares:

```bash
# Isso falhará se criar uma dependência circular:
ttr link tasks --from TASK-A --to TASK-B --project PROJ-1 --company COMP-1
# Erro: Dependência circular detectada: TASK-A → TASK-B → ... → TASK-A
```

O sistema executa uma busca em profundidade para detectar ciclos antes de criar dependências.

## Melhores Práticas

1. **Planejar Antes de Vincular**: Entender sua sequência de tarefas antes de criar dependências
2. **Usar Códigos de Tarefa Descritivos**: Códigos claros tornam dependências mais fáceis de gerenciar
3. **Manter Dependências Simples**: Evitar grafos de dependências excessivamente complicados
4. **Revisão Regular**: Revisar e atualizar dependências periodicamente conforme projetos evoluem
5. **Combinar com CPM**: Usar dependências com CPM para otimizar agendamentos de projetos

## Troubleshooting

### Problemas Comuns

**Erro "Tarefa não encontrada":**
- Verificar códigos de tarefas estão corretos
- Garantir tarefas existem no projeto especificado
- Verificar códigos de projeto e empresa

**Erro "Dependência circular detectada":**
- Revisar sua cadeia de dependências
- Desvincular dependências desnecessárias
- Reorganizar sequência de tarefas

**Dependências não aparecem no CPM:**
- Verificar dependências estão em `.ttr/dependencies.yaml`
- Verificar códigos de tarefas correspondem exatamente
- Garantir contexto de projeto está correto

**Comando link tem sucesso mas dependência não salva:**
- Verificar permissões de arquivo em `.ttr/dependencies.yaml`
- Verificar estrutura de projeto está correta
- Verificar erros na saída do console

## Exemplos

### Dependências Lineares Simples

```bash
# Criar uma cadeia simples: A → B → C
ttr link tasks --from TASK-B --to TASK-A --project PROJ-1 --company COMP-1
ttr link tasks --from TASK-C --to TASK-B --project PROJ-1 --company COMP-1

# Visualizar a cadeia
ttr task dependency summary --project PROJ-1 --company COMP-1
```

### Grafo de Dependências Complexo

```bash
# Múltiplas dependências de uma tarefa
ttr link tasks --from TASK-B --to TASK-A --project PROJ-1 --company COMP-1
ttr link tasks --from TASK-C --to TASK-A --project PROJ-1 --company COMP-1
ttr link tasks --from TASK-D --to TASK-A --project PROJ-1 --company COMP-1

# Múltiplas dependências para uma tarefa
ttr link tasks --from TASK-E --to TASK-B --project PROJ-1 --company COMP-1
ttr link tasks --from TASK-E --to TASK-C --project PROJ-1 --company COMP-1
ttr link tasks --from TASK-E --to TASK-D --project PROJ-1 --company COMP-1
```

### Removendo Dependências

```bash
# Remover uma dependência específica
ttr unlink tasks --from TASK-B --to TASK-A --project PROJ-1 --company COMP-1

# Remover todas as dependências de uma tarefa (uma por uma)
# Primeiro, visualizar dependências para ver o que precisa ser removido
ttr task dependency summary --project PROJ-1 --company COMP-1
# Depois desvincular cada dependência
```

---

**Veja Também:**
- [Guia CPM](./cpm.md) - Usando dependências para cálculos de caminho crítico
- [Dependências de Tarefas](./task-dependencies.md) - Documentação detalhada de dependências
- [Gestão de Tarefas](#task-management.md) - Gestão completa de tarefas

