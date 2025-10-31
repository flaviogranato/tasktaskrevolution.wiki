# Documentação do Sistema de Busca

## Visão Geral

O Sistema de Busca do TaskTaskRevolution fornece capacidades poderosas de busca de texto completo em todos os arquivos do projeto. Ele suporta busca tanto em metadados (frontmatter YAML) quanto em conteúdo, com opções avançadas de filtragem e formatação.

## Arquitetura

O Sistema de Busca segue os princípios de Clean Architecture com separação clara de responsabilidades:

- **Camada de Domínio**: Motor de busca principal e processamento de arquivos
- **Camada de Aplicação**: Casos de uso de busca e formatação de resultados
- **Camada de Interface**: Comandos CLI e interação do usuário

## Componentes Principais

### 1. Search Engine (`src/domain/shared/search_engine.rs`)

Funcionalidade principal de busca com indexação baseada em sistema de arquivos.

**Recursos:**
- Busca de texto completo em todos os arquivos
- Busca de metadados em frontmatter YAML
- Correspondência de padrões regex
- Busca case-sensitive e case-insensitive
- Correspondência de palavras completas
- Resultados contextuais
- Detecção de tipo de arquivo
- Pontuação de relevância

### 2. Search Executor (`src/application/search/search_executor.rs`)

Caso de uso de alto nível para executar buscas com várias opções.

**Tipos de Busca:**
- Busca geral em todos os arquivos
- Busca específica por entidade (projetos, tarefas, recursos, empresas)
- Busca específica por campo
- Busca apenas em metadados
- Busca apenas em conteúdo
- Busca regex

### 3. Search Result Formatter (`src/application/search/result_formatter.rs`)

Formata resultados de busca em vários formatos de saída.

**Formatos Suportados:**
- Table (padrão)
- JSON
- CSV
- List
- Compact
- Grouped
- Highlighted

### 4. Search Filter (`src/application/search/search_filter.rs`)

Filtragem avançada e refinamento de resultados de busca.

**Opções de Filtro:**
- Filtragem por tipo de arquivo
- Filtragem baseada em pontuação
- Filtragem por contagem de correspondências
- Filtragem por padrão de caminho
- Padrões de exclusão

## Exemplos de Uso

### Busca Básica

```rust
use task_task_revolution::application::search::{SearchExecutor, SearchOptions};

let executor = SearchExecutor::new(workspace_path);
let options = SearchOptions::default();
let results = executor.search("test project", options)?;
```

### Busca por Entidade Específica

```rust
// Buscar apenas em arquivos de projeto
let results = executor.search_by_entity_type(
    EntityType::Project,
    "active",
    options
)?;
```

### Opções Avançadas de Busca

```rust
let options = SearchOptions {
    case_sensitive: true,
    whole_word: true,
    regex: false,
    include_metadata: true,
    include_content: true,
    max_results: Some(100),
    context_lines: 3,
};
```

### Busca com Filtros

```rust
use task_task_revolution::application::search::{SearchFilter, SearchFilterBuilder};

// Filtrar por tipo de arquivo
let filter = SearchFilter::new()
    .file_types(vec![FileType::Project])
    .min_score(2.0)
    .build();

let filtered_results = filter.apply(&results);
```

## Uso via CLI

### Comando de Busca Básico

```bash
# Buscar por "test" em todos os arquivos
ttr search "test"

# Buscar com diferenciação de maiúsculas/minúsculas
ttr search "Test" --case-sensitive

# Buscar com correspondência de palavra completa
ttr search "test" --whole-word

# Buscar usando regex
ttr search "project-\d{3}" --regex
```

### Busca por Entidade Específica

```bash
# Buscar apenas em arquivos de projeto
ttr search "active" --entity-type project

# Buscar apenas em arquivos de tarefa
ttr search "planned" --entity-type task

# Buscar apenas em arquivos de recurso
ttr search "developer" --entity-type resource
```

### Opções Avançadas de Busca

```bash
# Buscar apenas em metadados
ttr search "status:active" --metadata-only

# Buscar apenas em conteúdo
ttr search "description" --content-only

# Limitar resultados
ttr search "test" --max-results 50

# Mostrar linhas de contexto
ttr search "error" --context-lines 5
```

### Formatos de Saída

```bash
# Formato tabela (padrão)
ttr search "test" --format table

# Formato JSON
ttr search "test" --format json

# Formato CSV
ttr search "test" --format csv

# Formato lista
ttr search "test" --format list

# Formato compacto
ttr search "test" --format compact

# Formato agrupado
ttr search "test" --format grouped

# Formato destacado
ttr search "test" --format highlighted
```

### Opções de Filtragem

```bash
# Filtrar por tipo de arquivo
ttr search "test" --file-type project

# Filtrar por pontuação
ttr search "test" --min-score 2.0 --max-score 5.0

# Filtrar por contagem de correspondências
ttr search "test" --min-matches 2 --max-matches 10

# Incluir/excluir padrões de caminho
ttr search "test" --include-path "projects" --exclude-path "temp"

# Mostrar estatísticas
ttr search "test" --stats
```

## Detecção de Tipo de Arquivo

O Sistema de Busca detecta automaticamente tipos de arquivo com base em sua localização e extensão:

- **Project**: `projects/*.yaml`
- **Task**: `tasks/*.yaml`
- **Resource**: `resources/*.yaml`
- **Company**: `companies/*.yaml`
- **Config**: `config.yaml`
- **Other**: Todos os outros arquivos

## Padrões de Busca

### Busca de Texto
- Case-insensitive por padrão
- Suporta correspondências parciais
- Escapa caracteres especiais de regex

### Busca Regex
- Use a flag `--regex` para padrões regex
- Suporte completo à sintaxe regex
- Sensibilidade a maiúsculas/minúsculas controlada por `--case-sensitive`

### Busca de Palavra Completa
- Use a flag `--whole-word`
- Corresponde apenas palavras completas
- Útil para evitar correspondências parciais

## Formatação de Resultados

### Formato Tabela
```
Search Results
==============

1. projects/test.yaml
   Type: project | Score: 2.50
   Matches:
     Line 3: name: Test Project
     Context before: status: active
     Context after: description: A test project

2. tasks/task1.yaml
   Type: task | Score: 1.80
   Matches:
     Line 2: name: Test Task
```

### Formato JSON
```json
[
  {
    "file_path": "projects/test.yaml",
    "matches": [
      {
        "line_number": 3,
        "line_content": "name: Test Project",
        "match_start": 6,
        "match_end": 10,
        "context_before": "status: active",
        "context_after": "description: A test project"
      }
    ],
    "score": 2.5,
    "file_type": "Project"
  }
]
```

### Formato Destacado
```
Search Results (Highlighted)
============================

1. projects/test.yaml
   Type: project | Score: 2.50
   Matches:
     Line 3: name: >>>Test<<< Project
```

## Considerações de Performance

- A busca é realizada sob demanda (sem indexação)
- Arquivos grandes são processados linha por linha
- O uso de memória escala com o tamanho do arquivo
- Use `--max-results` para limitar a saída
- Considere usar filtros para estreitar o escopo da busca

## Tratamento de Erros

O Sistema de Busca fornece tratamento abrangente de erros:

- **SearchError::InvalidPattern**: Padrões regex inválidos
- **SearchError::FileReadError**: Erros de acesso a arquivos
- **SearchError::RegexError**: Erros de compilação regex
- **SearchError::NoResults**: Nenhuma correspondência encontrada

## Extensibilidade

O Sistema de Busca foi projetado para ser extensível:

1. **Novos Tipos de Arquivo**: Estender o enum `FileType`
2. **Novas Opções de Busca**: Adicionar à struct `SearchOptions`
3. **Novos Formatadores**: Implementar formatadores customizados
4. **Novos Filtros**: Estender a classe `SearchFilter`

## Integração com Sistema de Consultas

O Sistema de Busca complementa o Sistema de Consultas:

- **Sistema de Consultas**: Consultas estruturadas em entidades carregadas
- **Sistema de Busca**: Busca de texto completo em todos os arquivos
- **Combinado**: Use busca para encontrar arquivos, depois use consulta para filtrar entidades

Exemplo de fluxo de trabalho:
```bash
# Encontrar arquivos contendo "test"
ttr search "test" --entity-type project

# Consultar os projetos encontrados
ttr query --field name --operator "~" --value "test" --entity-type project
```

## Testes

O Sistema de Busca inclui testes abrangentes:

- Testes unitários para componentes individuais
- Testes de integração para funcionalidade end-to-end
- Testes de performance para arquivos grandes
- Testes de tratamento de erros

Executar testes com:
```bash
cargo test search
cargo test integration::search_system_test
```

## Melhores Práticas

1. **Use tipos de busca apropriados**:
   - Busca de texto para conteúdo geral
   - Busca regex para padrões estruturados
   - Busca específica por entidade para resultados direcionados

2. **Otimize performance**:
   - Use filtros para estreitar o escopo da busca
   - Limite resultados com `--max-results`
   - Use `--metadata-only` quando apropriado

3. **Formate saída apropriadamente**:
   - Use formato tabela para leitura humana
   - Use formato JSON para processamento programático
   - Use formato CSV para análise de dados

4. **Combine com Sistema de Consultas**:
   - Use busca para encontrar arquivos relevantes
   - Use consulta para filtrar e analisar entidades
   - Aproveite ambos os sistemas para análise abrangente

