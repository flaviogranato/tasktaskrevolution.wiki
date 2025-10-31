# Guia de Troubleshooting

Este guia ajuda a diagnosticar e resolver problemas comuns ao usar TaskTaskRevolution.

> **Documentação Relacionada:**
> - [Getting Started](Home-EN) - Configuração inicial
> - [Referência CLI](./cli-reference.md) - Referência de comandos
> - [Guia de Configuração](Configuration-EN) - Opções de configuração

## Problemas Comuns

### Erros de Entidade Não Encontrada

#### Projeto Não Encontrado

**Mensagem de Erro:**
```
ProjectNotFound { code: "PROJ-001" }
```

**Soluções:**
1. Verificar código do projeto está correto: `ttr list projects --company TECH-001`
2. Verificar projeto existe no contexto correto da empresa
3. Verificar código da empresa está correto: `ttr list companies`
4. Verificar estrutura de arquivos: Projetos devem estar em `.ttr/companies/{COMPANY}/projects/`

#### Tarefa Não Encontrada

**Mensagem de Erro:**
```
TaskNotFound { code: "TASK-001" }
```

**Soluções:**
1. Verificar código da tarefa está correto: `ttr list tasks --project PROJ-001 --company TECH-001`
2. Verificar tarefa existe no projeto especificado
3. Verificar códigos de projeto e empresa estão corretos
4. Verificar estrutura de arquivos: Tarefas devem estar em `.ttr/companies/{COMPANY}/projects/{PROJECT}/tasks/`

#### Recurso Não Encontrado

**Mensagem de Erro:**
```
ResourceNotFound { code: "DEV-001" }
```

**Soluções:**
1. Verificar código do recurso está correto: `ttr list resources --company TECH-001`
2. Verificar recurso existe no contexto correto empresa/projeto
3. Verificar escopo do recurso (Company vs Project)
4. Verificar estrutura de arquivos: Recursos devem estar em `.ttr/companies/{COMPANY}/resources/` ou `.ttr/companies/{COMPANY}/projects/{PROJECT}/resources/`

#### Empresa Não Encontrada

**Mensagem de Erro:**
```
CompanyNotFound { code: "TECH-001" }
```

**Soluções:**
1. Verificar código da empresa está correto: `ttr list companies`
2. Verificar workspace está inicializado: `ttr init`
3. Verificar estrutura de arquivos: Empresa deve estar em `.ttr/companies/{COMPANY}/`

### Erros de Validação

#### Validação de Projeto Falhou

**Mensagem de Erro:**
```
ProjectValidationFailed { details: "..." }
```

**Causas Comuns:**
- Formato de data inválido (deve ser YYYY-MM-DD)
- Data de término antes da data de início
- Campos obrigatórios faltando
- Formato de código de projeto inválido

**Soluções:**
1. Verificar formato de data: Usar formato ISO 8601 (YYYY-MM-DD)
2. Verificar data de início está antes da data de término
3. Verificar campos obrigatórios são fornecidos
4. Validar formato de código de projeto
5. Executar validação: `ttr validate`

#### Validação de Tarefa Falhou

**Mensagem de Erro:**
```
TaskValidationFailed { details: "..." }
```

**Causas Comuns:**
- Formato de data inválido
- Data de vencimento antes da data de início
- Campos obrigatórios faltando
- Formato de código de tarefa inválido

**Soluções:**
1. Verificar formato de data: Usar formato ISO 8601 (YYYY-MM-DD)
2. Verificar data de início está antes da data de vencimento
3. Verificar campos obrigatórios são fornecidos
4. Validar formato de código de tarefa
5. Executar validação: `ttr validate`

#### Validação de Recurso Falhou

**Mensagem de Erro:**
```
ResourceValidationFailed { details: "..." }
```

**Causas Comuns:**
- Formato de email inválido
- Tipo de recurso inválido
- Campos obrigatórios faltando
- Formato de código de recurso inválido

**Soluções:**
1. Verificar formato de email é válido
2. Verificar tipo de recurso é válido
3. Garantir campos obrigatórios são fornecidos
4. Validar formato de código de recurso
5. Executar validação: `ttr validate`

### Erros de Configuração

#### Configuração Não Encontrada

**Mensagem de Erro:**
```
ConfigurationNotFound { path: "..." }
```

**Soluções:**
1. Verificar workspace está inicializado: `ttr init`
2. Verificar `config.yaml` existe na raiz do workspace
3. Reinicializar workspace se necessário: `ttr init --name "Your Name" --email "your@email.com" --company "Your Company"`

#### Configuração Inválida

**Mensagem de Erro:**
```
ConfigurationInvalid { field: "...", value: "...", reason: "..." }
```

**Soluções:**
1. Verificar arquivo de configuração: `cat config.yaml`
2. Verificar valores de campos estão corretos
3. Verificar documentação do schema de configuração
4. Corrigir valores inválidos e tentar novamente

### Erros de Lógica de Negócio

#### Falha na Atribuição de Tarefa

**Mensagem de Erro:**
```
TaskAssignmentFailed { reason: "..." }
```

**Causas Comuns:**
- Recurso já na capacidade máxima
- Limites WIP excedidos
- Recurso não disponível
- Atribuição de recurso inválida

**Soluções:**
1. Verificar status WIP do recurso: `ttr wip status --resource DEV-001`
2. Verificar recurso está disponível: `ttr resource describe --code DEV-001`
3. Verificar atribuições de tarefas atuais: `ttr list tasks --resource DEV-001`
4. Ajustar limites WIP se necessário: `ttr wip set --resource DEV-001 --max-tasks 6`

#### Dependência Circular Detectada

**Mensagem de Erro:**
```
CircularDependency { task_codes: "..." }
```

**Soluções:**
1. Revisar cadeia de dependências: `ttr task dependency summary --project PROJ-001`
2. Identificar caminho circular na mensagem de erro
3. Remover dependência que cria ciclo: `ttr unlink tasks --from TASK-A --to TASK-B --project PROJ-001`
4. Reorganizar dependências de tarefas para evitar ciclos

#### Modificação Não Permitida

**Mensagem de Erro:**
```
ModificationNotAllowed { entity: "...", state: "...", reason: "..." }
```

**Soluções:**
1. Verificar estado atual da entidade: `ttr task describe --code TASK-001`
2. Revisar regras de transição de estado
3. Atualizar estado primeiro se necessário: `ttr update task --code TASK-001 --status InProgress`
4. Verificar operação é permitida no estado atual

### Erros de I/O

#### Arquivo Não Encontrado

**Mensagem de Erro:**
```
FileNotFound { path: "..." }
```

**Soluções:**
1. Verificar caminho do arquivo está correto
2. Verificar estrutura do workspace existe
3. Executar validação para verificar estrutura: `ttr validate`
4. Recriar arquivos faltando se necessário

#### Erro de Leitura de Arquivo

**Mensagem de Erro:**
```
FileReadError { path: "...", details: "..." }
```

**Soluções:**
1. Verificar permissões do arquivo: `ls -la .ttr/`
2. Verificar arquivo não está corrompido
3. Verificar espaço em disco: `df -h`
4. Tentar recriar entidade se arquivo está corrompido

#### Erro de Escrita de Arquivo

**Mensagem de Erro:**
```
FileWriteError { path: "...", details: "..." }
```

**Soluções:**
1. Verificar permissões de escrita: `ls -la .ttr/`
2. Verificar espaço em disco: `df -h`
3. Verificar diretório existe: `ls -la .ttr/companies/`
4. Criar diretórios se faltando

### Erros de Serialização

#### Erro de Análise de Arquivo

**Mensagem de Erro:**
```
FileParseError { path: "...", format: "...", details: "..." }
```

**Causas Comuns:**
- Sintaxe YAML inválida
- Campos obrigatórios faltando
- Tipos de dados inválidos
- Arquivo corrompido

**Soluções:**
1. Validar sintaxe YAML: `yamllint .ttr/**/*.yaml`
2. Verificar conteúdo do arquivo: `cat .ttr/companies/TECH-001/projects/PROJ-001.yaml`
3. Verificar campos obrigatórios estão presentes
4. Corrigir erros de sintaxe YAML
5. Restaurar de backup se arquivo está corrompido

#### Erro de Desserialização

**Mensagem de Erro:**
```
DeserializationError { format: "...", details: "..." }
```

**Soluções:**
1. Verificar formato de dados corresponde ao schema esperado
2. Verificar tipos de dados estão corretos
3. Verificar campos faltando ou extras
4. Revisar documentação do schema

## Problemas de Comandos Específicos

### Problemas com Comando Init

**Problema:** Falha na inicialização do workspace

**Soluções:**
1. Verificar se workspace já existe: `ls -la .ttr/`
2. Remover workspace existente se necessário: `rm -rf .ttr/`
3. Verificar permissões de escrita no diretório atual
4. Verificar espaço disponível em disco

### Problemas com Comando Create

**Problema:** Não é possível criar entidades

**Soluções:**
1. Verificar workspace está inicializado: `ls -la .ttr/`
2. Verificar campos obrigatórios são fornecidos
3. Verificar códigos de entidades são únicos
4. Verificar contexto empresa/projeto está correto

### Problemas com Comando Link

**Problema:** Não é possível vincular tarefas

**Soluções:**
1. Verificar ambas tarefas existem: `ttr list tasks --project PROJ-001`
2. Verificar tarefas estão no mesmo projeto
3. Verificar não há dependências circulares: Verificar mensagem de erro para caminho do ciclo
4. Verificar códigos de projeto/empresa estão corretos

### Problemas com Comando Query

**Problema:** Query retorna resultados inesperados

**Soluções:**
1. Verificar sintaxe da query: Verificar [Guia de Query](./query-system.md)
2. Verificar nomes de campos estão corretos
3. Verificar tipo de entidade corresponde: `--entity-type project`
4. Testar com query mais simples primeiro

### Problemas com Comando Search

**Problema:** Busca não encontra resultados esperados

**Soluções:**
1. Verificar sintaxe de busca: Verificar [Guia de Busca](./search-system.md)
2. Verificar filtro de tipo de entidade: `--entity-type task`
3. Tentar termos de busca diferentes
4. Verificar permissões de arquivo e estrutura

### Problemas com Comando Validate

**Problema:** Validação reporta erros

**Soluções:**
1. Revisar saída de validação: `ttr validate`
2. Corrigir erros um por um
3. Usar flag `--strict` para erros detalhados
4. Verificar guia de validação para significados de erros

### Problemas com Comando Report

**Problema:** Geração de relatório falha

**Soluções:**
1. Verificar tipo de relatório está correto: `--type task`
2. Verificar filtros são válidos
3. Verificar permissões do diretório de saída
4. Verificar template existe (se usando `--template`)

## Problemas de Performance

### Execução Lenta de Comandos

**Soluções:**
1. Verificar tamanho do workspace: `du -sh .ttr/`
2. Reduzir tamanho dos dados se workspace é muito grande
3. Usar filtros para limitar dados processados
4. Verificar recursos do sistema: `top` ou `htop`

### Alto Uso de Memória

**Soluções:**
1. Reduzir tamanho do workspace
2. Usar paginação para queries grandes
3. Filtrar dados antes de processar
4. Fechar outras aplicações

## Problemas de Sistema de Arquivos

### Workspace Corrompido

**Sintomas:**
- Comandos falham com erros de análise
- Dados faltando
- Estado inconsistente

**Soluções:**
1. Fazer backup do workspace atual: `cp -r .ttr .ttr.backup`
2. Executar validação: `ttr validate --strict`
3. Identificar arquivos corrompidos
4. Restaurar de backup ou regenerar
5. Usar ferramentas de migração se disponíveis

### Problemas de Permissões

**Soluções:**
1. Verificar permissões de arquivos: `ls -la .ttr/`
2. Corrigir permissões: `chmod -R u+w .ttr/`
3. Verificar permissões de diretórios
4. Verificar usuário tem acesso de escrita

## Obtendo Ajuda

### Comandos de Diagnóstico

```bash
# Verificar status do workspace
ttr validate

# Listar todas as entidades
ttr list companies
ttr list projects --company TECH-001
ttr list tasks --project PROJ-001 --company TECH-001

# Verificar configuração
cat config.yaml

# Verificar estrutura de arquivos
tree .ttr/ -L 3
```

### Informações de Debug

Habilitar saída verbosa:
```bash
# Alguns comandos suportam flag --verbose
ttr validate --verbose
```

### Reportando Problemas

Ao reportar problemas, incluir:
1. Comando que falhou
2. Mensagem de erro completa
3. Estrutura do workspace: `tree .ttr/ -L 3`
4. Configuração: `cat config.yaml`
5. Informações do sistema: OS, versão do Rust

## Dicas de Prevenção

1. **Validação Regular**: Executar `ttr validate` regularmente
2. **Backup do Workspace**: Manter backups do diretório `.ttr/`
3. **Usar Controle de Versão**: Commitar workspace no git
4. **Verificar Antes de Operações**: Verificar entidades existem antes de vincular/atribuir
5. **Monitorar Limites WIP**: Verificar status WIP regularmente
6. **Validar Dados**: Usar validação `--strict` antes de operações críticas

---

**Veja Também:**
- [Guia de Configuração](Configuration-EN) - Setup e configuração
- [Referência CLI](./cli-reference.md) - Referência completa de comandos
- [Guia de Validação](./testing-guide.md) - Validação e testes

