# Tutorial de Comandos Básicos

Um guia simples e passo a passo para começar com os comandos mais comuns do TaskTaskRevolution.

## Visão Geral

Este tutorial cobre os comandos essenciais que você usará diariamente:
- Criar entidades (empresas, projetos, tarefas, recursos)
- Listar o que você tem
- Atualizar entidades
- Deletar entidades

## Pré-requisitos

- TaskTaskRevolution instalado (comando `ttr` disponível)
- Entendimento básico de terminal/linha de comando

## Passo 1: Inicializar Seu Workspace

Antes de criar qualquer coisa, você precisa inicializar seu workspace:

```bash
ttr init \
  --name "Seu Nome" \
  --email "seu.email@exemplo.com" \
  --company-name "Minha Empresa"
```

Isso cria a estrutura básica para seu sistema de gerenciamento de projetos.

### Alternativa: Início Rápido com Exemplos

Para um início mais rápido com dados de exemplo para explorar:

```bash
ttr workspace init --with-examples
```

Isso cria:
- Empresas, projetos, tarefas e recursos de exemplo
- Fluxos de trabalho de exemplo para aprender
- Um workspace totalmente configurado pronto para usar
```

## Passo 2: Criar Sua Primeira Empresa

Empresas são a unidade organizacional de nível superior:

```bash
ttr create company \
  --name "Tech Corp" \
  --code "TECH-001" \
  --description "Nossa empresa de tecnologia"
```

**Saída:**
```
✅ Empresa criada com sucesso: TECH-001
```

## Passo 3: Criar um Projeto

Projetos pertencem a empresas e organizam trabalho:

```bash
ttr create project \
  --name "Redesign do Website" \
  --code "WEB-001" \
  --company "TECH-001" \
  --start-date "2025-02-01" \
  --end-date "2025-06-30" \
  --description "Redesenhar website da empresa"
```

**Opções:**
- `--name`: Nome do projeto
- `--code`: Identificador único do projeto
- `--company`: Código da empresa à qual pertence
- `--start-date`: Início do projeto (AAAA-MM-DD)
- `--end-date`: Fim do projeto (AAAA-MM-DD)
- `--description`: Descrição opcional

## Passo 4: Criar um Recurso (Membro da Equipe)

Recursos são pessoas que trabalham em projetos:

```bash
ttr create resource \
  --name "João Silva" \
  --code "DEV-001" \
  --type "Desenvolvedor" \
  --email "joao@exemplo.com" \
  --company "TECH-001" \
  --description "Desenvolvedor Full-Stack Sênior"
```

**Opções:**
- `--name`: Nome da pessoa
- `--code`: Identificador único (ex: DEV-001, DSG-001)
- `--type`: Tipo de função (Desenvolvedor, Designer, Gerente, etc.)
- `--email`: Endereço de email
- `--company`: Empresa à qual pertence

## Passo 5: Criar Tarefas

Tarefas são os itens de trabalho dentro de projetos:

```bash
ttr create task \
  --name "Projetar Homepage" \
  --code "TASK-001" \
  --project "WEB-001" \
  --company "TECH-001" \
  --start-date "2025-02-01" \
  --due-date "2025-02-15" \
  --description "Projetar layout da nova homepage" \
  --assigned-resources "DEV-001"
```

**Opções:**
- `--name`: Nome da tarefa
- `--code`: Identificador único da tarefa
- `--project`: Código do projeto
- `--company`: Código da empresa
- `--start-date`: Quando a tarefa começa
- `--due-date`: Quando a tarefa é devida
- `--assigned-resources`: Códigos de recursos separados por vírgula (ex: "DEV-001,DSG-001")

## Passo 6: Ver Detalhes das Entidades

### Descrever uma Tarefa

Ver informações detalhadas sobre uma tarefa:

```bash
ttr task describe \
  --code "TASK-001" \
  --project "WEB-001" \
  --company "TECH-001"
```

Isso mostra:
- Detalhes e status da tarefa
- Recursos atribuídos
- Datas e dependências
- Informações relacionadas

### Descrever um Projeto

Ver informações detalhadas sobre um projeto:

```bash
ttr project describe \
  --code "WEB-001" \
  --company "TECH-001"
```

### Descrever um Recurso

Ver informações detalhadas sobre um recurso:

```bash
ttr resource describe --code "DEV-001"
```

## Passo 7: Listar Suas Entidades

### Listar Todas as Empresas

```bash
ttr list companies
```

### Listar Projetos

```bash
# Todos os projetos
ttr list projects

# Projetos em uma empresa específica
ttr list projects --company TECH-001
```

### Listar Tarefas

```bash
# Todas as tarefas
ttr list tasks

# Tarefas em um projeto
ttr list tasks --project WEB-001

# Tarefas em uma empresa
ttr list tasks --company TECH-001
```

### Listar Recursos

```bash
# Todos os recursos
ttr list resources

# Recursos em uma empresa
ttr list resources --company TECH-001
```

## Passo 8: Atualizar Entidades

### Atualizar um Projeto

```bash
ttr update project \
  --code "WEB-001" \
  --company "TECH-001" \
  --name "Redesign do Website v2" \
  --end-date "2025-07-31"
```

Você só precisa especificar os campos que deseja alterar.

### Atualizar uma Tarefa

```bash
ttr update task \
  --code "TASK-001" \
  --project "WEB-001" \
  --company "TECH-001" \
  --due-date "2025-02-20" \
  --description "Descrição atualizada"
```

### Atualizar um Recurso

```bash
ttr update resource \
  --code "DEV-001" \
  --company "TECH-001" \
  --email "joao.silva@exemplo.com"
```

## Passo 9: Validar Seus Dados

Antes de fazer alterações importantes, valide seus dados:

```bash
# Validar todas as entidades
ttr validate

# Validar com modo estrito (mais verificações)
ttr validate --strict

# Validar tipo de entidade específico
ttr validate --entity-type project
```

A validação verifica:
- Integridade dos dados
- Consistência de referências (empresas, projetos, tarefas)
- Campos obrigatórios
- Intervalos de datas
- Regras de negócio

## Passo 10: Deletar Entidades

**⚠️ Atenção:** A exclusão é permanente!

### Deletar uma Tarefa

```bash
ttr delete task \
  --code "TASK-001" \
  --project "WEB-001" \
  --company "TECH-001"
```

### Deletar um Projeto

```bash
ttr delete project \
  --code "WEB-001" \
  --company "TECH-001"
```

### Deletar um Recurso

```bash
ttr delete resource \
  --code "DEV-001" \
  --company "TECH-001"
```

## Exemplo de Fluxo de Trabalho Comum

Aqui está um exemplo completo de fluxo de trabalho:

```bash
# 1. Inicializar workspace
ttr init --name "Alice" --email "alice@exemplo.com"

# 2. Criar empresa
ttr create company --name "Acme Inc" --code "ACME"

# 3. Criar projeto
ttr create project \
  --name "App Mobile" \
  --code "MOBILE-APP" \
  --company "ACME" \
  --start-date "2025-02-01" \
  --end-date "2025-08-31"

# 4. Criar membros da equipe
ttr create resource \
  --name "Bob" --code "DEV-001" --type "Desenvolvedor" \
  --email "bob@exemplo.com" --company "ACME"

ttr create resource \
  --name "Carol" --code "DSG-001" --type "Designer" \
  --email "carol@exemplo.com" --company "ACME"

# 5. Criar tarefas
ttr create task \
  --name "Design UI" --code "TASK-001" \
  --project "MOBILE-APP" --company "ACME" \
  --start-date "2025-02-01" --due-date "2025-02-28" \
  --assigned-resources "DSG-001"

ttr create task \
  --name "API Backend" --code "TASK-002" \
  --project "MOBILE-APP" --company "ACME" \
  --start-date "2025-03-01" --due-date "2025-03-31" \
  --assigned-resources "DEV-001"

# 6. Listar tudo
ttr list projects --company ACME
ttr list tasks --project MOBILE-APP
ttr list resources --company ACME

# 7. Atualizar status da tarefa
ttr update task \
  --code "TASK-001" --project "MOBILE-APP" --company "ACME" \
  --due-date "2025-03-05"
```

## Referência Rápida

### Comandos de Criação

```bash
# Empresa
ttr create company --name "Nome" --code "CODIGO"

# Projeto
ttr create project --name "Nome" --code "CODIGO" \
  --company "EMPRESA" --start-date "AAAA-MM-DD" --end-date "AAAA-MM-DD"

# Tarefa
ttr create task --name "Nome" --code "CODIGO" \
  --project "PROJETO" --company "EMPRESA" \
  --start-date "AAAA-MM-DD" --due-date "AAAA-MM-DD"

# Recurso
ttr create resource --name "Nome" --code "CODIGO" \
  --type "Tipo" --email "email@exemplo.com" --company "EMPRESA"
```

### Comandos de Listagem

```bash
ttr list companies
ttr list projects [--company CODIGO]
ttr list tasks [--project CODIGO] [--company CODIGO]
ttr list resources [--company CODIGO]
```

### Comandos de Atualização

```bash
ttr update project --code "CODIGO" [--company "EMPRESA"] [--name "NOVO"] [--end-date "DATA"]
ttr update task --code "CODIGO" [--project "PROJETO"] [--company "EMPRESA"] [--due-date "DATA"]
ttr update resource --code "CODIGO" [--company "EMPRESA"] [--email "EMAIL"]
```

### Comandos de Exclusão

```bash
ttr delete project --code "CODIGO" [--company "EMPRESA"]
ttr delete task --code "CODIGO" [--project "PROJETO"] [--company "EMPRESA"]
ttr delete resource --code "CODIGO" [--company "EMPRESA"]
```

## Dicas

1. **Use códigos consistentes**: Use padrões como `PROJ-001`, `TASK-001`, `DEV-001`
2. **Formato de datas**: Sempre use `AAAA-MM-DD` (ex: `2025-02-15`)
3. **Contexto de empresa**: Se estiver em um diretório de empresa, `--company` se torna opcional
4. **Códigos auto-gerados**: Se omitir `--code`, o TTR irá auto-gerar um
5. **Múltiplos recursos**: Separe códigos com vírgulas: `"DEV-001,DSG-001"`

## Próximos Passos

Agora que você conhece o básico:
- Aprenda sobre [templates](../template-guide.md) para criar projetos rapidamente
- Explore [vincular tarefas](../link-unlink-guide.md) para criar dependências
- Confira [consultas](../query-system.md) para filtrar e encontrar entidades
- Leia o [tutorial completo](tutorial-completo-PT) para recursos avançados

## Documentação Relacionada

- [Guia de Início Rápido](../getting-started/quick-start.md)
- [Tutorial Completo](tutorial-completo-PT)
- [Tutorial Agile](tutorial-agile-PT)
- [Referência CLI](cli-reference-PT)

---

**Versão:** v0.7.0  
**Última Atualização:** 2025-01-31  
**Dificuldade:** Iniciante



---

[← Voltar para Home](Home-PT) | [English Documentation](Basic-Commands-Tutorial-EN)
