# Documentação do Sistema de Consultas

## Visão Geral

O Sistema de Consultas do TaskTaskRevolution fornece uma forma poderosa e flexível de consultar e filtrar entidades (projetos, tarefas, recursos) usando uma linguagem de consulta específica do domínio. O sistema suporta operações complexas de filtragem, agregação, ordenação e paginação.

## Arquitetura

O Sistema de Consultas segue os princípios de Clean Architecture com separação clara de responsabilidades:

- **Camada de Domínio**: Lógica principal de parsing e execução de consultas
- **Camada de Aplicação**: Casos de uso e lógica de negócio
- **Camada de Interface**: Comandos CLI e interação do usuário

## Componentes Principais

### 1. Query Parser (`src/domain/shared/query_parser.rs`)

Analisa strings de consulta em uma representação de Árvore de Sintaxe Abstrata (AST).

**Operadores Suportados:**
- `=` - Igual
- `!=` - Diferente
- `>` - Maior que
- `<` - Menor que
- `>=` - Maior ou igual
- `<=` - Menor ou igual
- `~` - Contém
- `!~` - Não contém

**Operadores Lógicos:**
- `AND` - E lógico
- `OR` - OU lógico
- `NOT` - NÃO lógico

**Agregações:**
- `COUNT` - Contar registros
- `SUM(field)` - Soma de campo numérico
- `AVG(field)` - Média de campo numérico
- `MIN(field)` - Valor mínimo
- `MAX(field)` - Valor máximo

### 2. Query Engine (`src/domain/shared/query_engine.rs`)

Executa consultas contra coleções de entidades que implementam o trait `Queryable`.

**Recursos:**
- Avaliação de expressões
- Cálculos de agregação
- Ordenação e paginação
- Acesso type-safe a campos

### 3. Query Executor (`src/application/query/query_executor.rs`)

Caso de uso de alto nível para executar consultas com integração de repositório.

**Tipos de Entidade Suportados:**
- `Project` - Entidades de projeto
- `Task` - Entidades de tarefa
- `Resource` - Entidades de recurso

### 4. Query Builder (`src/application/query/query_builder.rs`)

API fluente para construir consultas programaticamente.

### 5. Query Validator (`src/application/query/query_validator.rs`)

Valida consultas contra schemas de entidades e regras de negócio.

## Exemplos de Uso

### Filtragem Básica

```rust
// Filtro simples
let query = QueryBuilder::new()
    .filter("status", "=", QueryValue::String("active".to_string()))
    .build()?;

// Filtro complexo com operadores lógicos
let query = QueryBuilder::new()
    .filter("status", "=", QueryValue::String("active".to_string()))
    .filter("priority", ">", QueryValue::String("medium".to_string()))
    .build()?;
```

### Agregações

```rust
// Contar projetos ativos
let query = QueryBuilder::new()
    .filter("status", "=", QueryValue::String("active".to_string()))
    .count()
    .build()?;

// Somar contagens de tarefas
let query = QueryBuilder::new()
    .filter("status", "=", QueryValue::String("active".to_string()))
    .sum("task_count")
    .build()?;
```

### Ordenação e Paginação

```rust
// Ordenar por nome ascendente, limitar a 10 resultados
let query = QueryBuilder::new()
    .filter("status", "=", QueryValue::String("active".to_string()))
    .sort_asc("name")
    .limit(10)
    .build()?;

// Ordenar por prioridade descendente com offset
let query = QueryBuilder::new()
    .filter("status", "=", QueryValue::String("active".to_string()))
    .sort_desc("priority")
    .limit(20)
    .offset(10)
    .build()?;
```

### Consultas String

```rust
// Analisar string de consulta
let mut parser = QueryParser::new("status:active AND priority:high".to_string());
let query = parser.parse()?;
```

## Uso via CLI

### Comando de Consulta Básico

```bash
# Consultar projetos ativos
ttr query --query "status:active" --entity-type project

# Consultar com parâmetros individuais
ttr query --field status --operator "=" --value active --entity-type project

# Mostrar campos disponíveis
ttr query --entity-type project --show-fields
```

### Consultas de Agregação

```bash
# Contar projetos ativos
ttr query --field status --operator "=" --value active --aggregate count

# Somar contagens de tarefas
ttr query --field status --operator "=" --value active --aggregate sum --aggregate-field task_count
```

### Ordenação e Paginação

```bash
# Ordenar por nome descendente
ttr query --field status --operator "=" --value active --sort name --order desc

# Paginar resultados
ttr query --field status --operator "=" --value active --limit 10 --offset 0
```

## Campos Disponíveis

### Campos de Projeto
- `id`, `code`, `name`, `description`
- `status`, `priority`, `start_date`, `end_date`
- `actual_start_date`, `actual_end_date`
- `company_code`, `manager_id`, `created_by`
- `created_at`, `updated_at`
- `task_count`, `resource_count`, `is_active`, `priority_weight`

### Campos de Tarefa
- `id`, `project_code`, `code`, `name`, `description`
- `status`, `start_date`, `due_date`, `actual_end_date`
- `priority`, `category`
- `dependency_count`, `assigned_resource_count`
- `is_overdue`, `days_until_due`, `priority_weight`

### Campos de Recurso
- `id`, `code`, `name`, `email`, `resource_type`, `scope`
- `project_id`, `start_date`, `end_date`
- `time_off_balance`, `vacation_count`, `time_off_history_count`
- `task_assignment_count`, `active_task_count`
- `current_allocation_percentage`, `is_wip_limits_exceeded`
- `wip_status`, `is_available`

## Sintaxe da Linguagem de Consulta

### Filtros Simples
```
field:value
field = value
field > value
field < value
field >= value
field <= value
field ~ value
field !~ value
```

### Operadores Lógicos
```
field1:value1 AND field2:value2
field1:value1 OR field2:value2
NOT field:value
(field1:value1 OR field2:value2) AND field3:value3
```

### Exemplos
```
# Projetos ativos com alta prioridade
status:active AND priority:high

# Projetos com contagem de tarefas maior que 5
task_count > 5

# Projetos contendo "test" no nome
name ~ "test"

# Projetos não cancelados
NOT status:cancelled

# Expressão complexa
(status:active OR status:pending) AND priority:high
```

## Tratamento de Erros

O Sistema de Consultas fornece tratamento abrangente de erros:

- **QueryParseError**: Erros de sintaxe em strings de consulta
- **QueryExecutionError**: Erros de runtime durante a execução
- **ValidationError**: Erros de validação de campos

## Considerações de Performance

- Consultas são executadas em memória para performance otimizada
- Grandes conjuntos de dados devem usar paginação para limitar uso de memória
- Agregações são calculadas apenas em resultados filtrados
- Ordenação é realizada após filtragem para eficiência

## Extensibilidade

O Sistema de Consultas foi projetado para ser extensível:

1. **Novos Tipos de Entidade**: Implementar o trait `Queryable`
2. **Novos Operadores**: Estender o enum `ComparisonOperator`
3. **Novas Agregações**: Adicionar ao enum `AggregationType`
4. **Validadores Customizados**: Estender a classe `QueryValidator`

## Testes

O Sistema de Consultas inclui testes abrangentes:

- Testes unitários para componentes individuais
- Testes de integração para funcionalidade end-to-end
- Testes de performance para grandes conjuntos de dados
- Testes de tratamento de erros

Executar testes com:
```bash
cargo test query
cargo test integration::query_engine_test
```

