# Perguntas Frequentes (FAQ)

Perguntas e respostas comuns sobre TaskTaskRevolution.

> **Documentação Relacionada:**
> - [Getting Started](Home-EN) - Instalação e configuração
> - [Quick Start](Quick-Start-EN) - Guia de início rápido
> - [Guia de Troubleshooting](./troubleshooting-guide.md) - Problemas comuns e soluções

## Perguntas Gerais

### O que é TaskTaskRevolution?

TaskTaskRevolution é um sistema poderoso e rico em recursos para gerenciamento de projetos construído com Rust. Fornece ferramentas abrangentes para gerenciar empresas, projetos, tarefas e recursos com capacidades avançadas de consulta, busca, relatórios e suporte multi-timezone para projetos globais.

### Como instalo TaskTaskRevolution?

Veja o [Guia de Instalação](Installation-EN) para instruções detalhadas. Instalação rápida:

```bash
cargo install --path .
# Ou
cargo build --release
```

### Qual versão do Rust é necessária?

TaskTaskRevolution requer Rust 1.70.0 ou posterior.

### Como começo?

Veja o [Guia de Início Rápido](Quick-Start-EN) para um tutorial passo a passo.

## Workspace e Configuração

### Como inicializo um workspace?

```bash
ttr init --name "Seu Nome" --email "seu@email.com" --company "Sua Empresa"
```

Ou use o início rápido com exemplos:

```bash
ttr workspace init --with-examples
```

### Onde os dados são armazenados?

Dados são armazenados no diretório `.ttr/` na raiz do seu workspace:
```
.ttr/
├── companies/
│   └── {COMPANY}/
│       ├── projects/
│       ├── resources/
│       └── tasks/
├── dependencies.yaml
└── config.yaml
```

### Posso usar múltiplos workspaces?

Sim, cada diretório pode ter seu próprio workspace. Basta executar `ttr init` em diretórios diferentes.

### Como configuro configurações de timezone?

Veja o [Guia de Configuração](Configuration-EN) e [Guia do Sistema de Timezone](./timezone-system.md).

## Entidades (Empresa, Projeto, Tarefa, Recurso)

### O que é uma empresa?

Uma empresa é uma unidade organizacional de nível superior que contém projetos, recursos e tarefas.

### Qual a diferença entre recursos no escopo da empresa e no escopo do projeto?

- **Escopo da empresa**: Recursos disponíveis para todos os projetos na empresa
- **Escopo do projeto**: Recursos disponíveis apenas para um projeto específico

Veja [Guia de Gestão de Recursos](./resource-management.md) para detalhes.

### Como crio entidades?

Use o comando `create` (ou alias `new`):

```bash
# Criar empresa
ttr create company --name "Tech Corp" --code "TECH-001"

# Criar projeto
ttr create project --name "Web App" --code "WEB-APP" --company "TECH-001"

# Criar tarefa
ttr create task --name "Login Feature" --project "WEB-APP" --company "TECH-001"

# Criar recurso
ttr create resource --name "John Doe" --type "Developer" --company "TECH-001"
```

### O que são códigos de entidades?

Códigos de entidades são identificadores únicos para entidades (ex: `TECH-001`, `WEB-APP`, `TASK-001`). São usados para referenciar entidades em comandos.

### Posso alterar códigos de entidades?

Códigos de entidades devem ser definidos ao criar entidades e normalmente não devem ser alterados. Se necessário, você pode precisar recriar a entidade.

## Gestão de Tarefas

### Como vinculo tarefas?

```bash
ttr link tasks --from TASK-001 --to TASK-002 --project WEB-APP --company TECH-001
```

Veja [Guia de Link e Unlink](./link-unlink-guide.md) para detalhes.

### Quais são os tipos de dependência?

TaskTaskRevolution suporta quatro tipos de dependência:
- **FS** (Finish-to-Start): Tarefa B não pode começar até Tarefa A terminar
- **SS** (Start-to-Start): Tarefa B não pode começar até Tarefa A começar
- **FF** (Finish-to-Finish): Tarefa B não pode terminar até Tarefa A terminar
- **SF** (Start-to-Finish): Tarefa B não pode terminar até Tarefa A começar

### Como funciona o CPM?

Veja o [Guia CPM](./cpm.md) para informações detalhadas sobre cálculos do Método do Caminho Crítico.

### Como atribuo recursos a tarefas?

```bash
ttr task assign-resource \
  --task TASK-001 \
  --resource DEV-001 \
  --project WEB-APP \
  --company TECH-001
```

## Busca e Consulta

### Qual a diferença entre busca e consulta?

- **Busca**: Busca full-text em todos os arquivos com regex e correspondência difusa
- **Consulta**: Consulta estruturada com filtragem, ordenação e agregação

Veja [Guia do Sistema de Busca](./search-system.md) e [Guia do Sistema de Consulta](./query-system.md).

### Como busco tarefas?

```bash
# Busca básica
ttr search "login"

# Buscar por tipo de entidade
ttr search "authentication" --entity-type task
```

### Como consulto entidades?

```bash
ttr query --entity-type task --query "status=InProgress AND priority>=5"
```

Veja [Guia do Sistema de Consulta](./query-system.md) para detalhes de sintaxe.

## Relatórios

### Como gero relatórios?

```bash
ttr report generate --type task --format json --output tasks.json
```

Veja [Guia de Relatórios](./report-guide.md) para opções detalhadas.

### Quais formatos de relatório são suportados?

- JSON
- CSV
- YAML
- PDF

### Posso filtrar relatórios?

Sim, use flags `--filter`, `--project`, `--company` ou `--resource`.

## Templates

### O que são templates?

Templates permitem criar rapidamente novos projetos com estrutura, tarefas e recursos predefinidos.

### Como uso templates?

```bash
# Listar templates
ttr template list

# Criar projeto a partir de template
ttr template create --template web-app --name "My App" --code APP-001 --company TECH-001
```

Veja [Guia de Templates](./template-guide.md) para detalhes.

### Posso criar templates customizados?

Sim, coloque arquivos YAML de template no diretório `templates/projects/`.

## Agile e WIP

### Como gerencio sprints?

```bash
ttr agile sprint create --name "Sprint 1" --project WEB-APP
```

Veja [Guia Agile](./agile-guide.md) para detalhes.

### O que são limites WIP?

Limites de Work In Progress (WIP) previnem sobrecarga de recursos limitando tarefas concorrentes.

### Como defino limites WIP?

```bash
ttr wip set --resource DEV-001 --max-tasks 5 --max-projects 3
```

Veja [Guia WIP](./wip-guide.md) para detalhes.

## Timezone

### Como lido com múltiplos timezones?

Veja o [Guia do Sistema de Timezone](./timezone-system.md) para gerenciamento abrangente de timezone.

### Como converto horários entre timezones?

```bash
ttr timezone convert --from "UTC" --to "America/New_York" --time "2024-01-15 14:00:00"
```

## Validação e Testes

### Como valido meu workspace?

```bash
ttr validate

# Com modo strict
ttr validate --strict
```

### O que a validação verifica?

Validação verifica:
- Integridade de entidades
- Consistência de dados
- Estrutura de arquivos
- Validade de configuração
- Validade de dependências

## Comandos CLI

### O que são aliases CLI?

Aliases CLI fornecem nomes de comandos mais curtos. Veja [Guia de Aliases CLI](./cli-aliases.md):
- `new` = `create`
- `ls` = `list`
- `edit` = `update`
- `rm` = `delete`
- `q` = `query`

### Como obtenho ajuda para um comando?

```bash
ttr --help
ttr create --help
ttr list --help
```

### Posso usar completions de shell?

Sim! Veja [Guia de Completions de Shell](./shell-completions.md) para bash, zsh, fish e PowerShell.

## Mensagens de Erro

### O que significa "Entidade não encontrada"?

A entidade (empresa, projeto, tarefa, recurso) com o código especificado não existe. Verifique o código está correto.

### O que significa "Limites WIP excedidos"?

O recurso atingiu seu limite máximo de tarefas concorrentes. Verifique status WIP: `ttr wip status --resource DEV-001`

### O que significa "Dependência circular detectada"?

Você criou um ciclo de dependência entre tarefas. Revise e remova dependências para quebrar o ciclo.

Veja [Guia de Troubleshooting](./troubleshooting-guide.md) para mais soluções de erros.

## Performance

### Comandos estão lentos. O que posso fazer?

1. Verificar tamanho do workspace: `du -sh .ttr/`
2. Usar filtros para limitar dados
3. Verificar recursos do sistema
4. Usar paginação para queries grandes

### Como posso otimizar performance?

1. Manter tamanho do workspace gerenciável
2. Usar índices para queries frequentes
3. Filtrar dados antes de processar
4. Usar formatos de saída apropriados

## Gerenciamento de Dados

### Posso fazer backup do meu workspace?

Sim! O workspace está no diretório `.ttr/`. Simplesmente copie:

```bash
cp -r .ttr .ttr.backup
```

### Posso usar controle de versão?

Sim! Você pode commitar o diretório `.ttr/` no git. Tenha cuidado com dados sensíveis em recursos.

### Como migro dados?

Veja o [Guia de Migração](./migration-guide.md) para instruções de migração de dados.

## Tópicos Avançados

### Como funciona o motor de consulta?

Veja o [Guia do Sistema de Consulta](./query-system.md) para detalhes de arquitetura e uso.

### Como funciona o sistema de busca?

Veja o [Guia do Sistema de Busca](./search-system.md) para detalhes de implementação e uso.

### Qual é a política de versionamento da API?

Veja o [Guia de Política de Versionamento da API](./api-version-policy.md) para estratégia de versionamento.

## Obtendo Ajuda

### Onde posso encontrar mais documentação?

- [Índice de Documentação](Home-EN)
- [Guias Getting Started](Home-EN)
- [Guias de Funcionalidades](./)
- [Exemplos](Home-EN)

### Como reporto bugs?

1. Verificar issues existentes no GitHub
2. Incluir mensagens de erro e passos para reproduzir
3. Incluir estrutura do workspace e configuração (remover dados sensíveis)

### Posso contribuir?

Sim! Veja [Guia de Contribuição](Home-EN) para detalhes.

---

**Veja Também:**
- [Getting Started](Home-EN) - Instalação e configuração
- [Quick Start](Quick-Start-EN) - Tutorial de início rápido
- [Guia de Troubleshooting](./troubleshooting-guide.md) - Problemas comuns

