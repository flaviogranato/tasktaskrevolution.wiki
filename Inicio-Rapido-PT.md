# Guia de Início Rápido

Comece a usar o TaskTaskRevolution em minutos!

## Pré-requisitos

- TaskTaskRevolution instalado (veja [Guia de Instalação](./installation.md))
- Familiaridade básica com interfaces de linha de comando

## Passo 1: Inicializar seu Workspace

Comece inicializando seu workspace:

```bash
ttr init --name "Seu Nome" --email "seu@email.com" --company "Sua Empresa"
```

Ou use o início rápido com exemplos:

```bash
ttr workspace init --with-examples
```

Isso cria:
- `config.yaml` - Configuração do workspace
- `.ttr/` diretório - Armazenamento interno de dados
- Exemplos de empresas, projetos e tarefas (se usar `--with-examples`)

## Passo 2: Criar sua Primeira Empresa

```bash
ttr create company --name "Tech Corp" --code "TECH-001"
```

## Passo 3: Criar seu Primeiro Projeto

```bash
ttr create project \
  --name "Aplicação Web" \
  --company TECH-001 \
  --start-date 2024-01-01 \
  --end-date 2024-12-31
```

## Passo 4: Criar sua Primeira Tarefa

```bash
ttr create task \
  --name "Implementar Login" \
  --project WEB-APP \
  --company TECH-001 \
  --start-date 2024-01-01 \
  --due-date 2024-01-15
```

## Passo 5: Criar um Recurso

```bash
ttr create resource \
  --name "João Silva" \
  --type "Developer" \
  --email "joao@example.com" \
  --company TECH-001
```

## Passo 6: Atribuir Recurso à Tarefa

```bash
ttr task assign-resource --task TASK-001 --resource DEV-001
```

## Passo 7: Listar suas Entidades

```bash
# Listar empresas
ttr list companies

# Listar projetos
ttr list projects --company TECH-001

# Listar tarefas
ttr list tasks --project WEB-APP --company TECH-001

# Listar recursos
ttr list resources --company TECH-001
```

## Passo 8: Ver Detalhes

```bash
# Descrever uma empresa
ttr company describe --code TECH-001

# Descrever um projeto
ttr project describe --code WEB-APP

# Descrever uma tarefa
ttr task describe --code TASK-001 --project WEB-APP --company TECH-001
```

## Passo 9: Gerar seu Primeiro Relatório

Gerar relatórios HTML:

```bash
ttr build --output dist --base-url "http://localhost:3000"
```

Servir localmente:

```bash
ttr serve --port 3000 --directory dist
```

Visite `http://localhost:3000` no seu navegador!

## Próximos Passos Comuns

### Vincular Tarefas com Dependências

```bash
ttr task link --from TASK-001 --to TASK-002 --type "depends_on"
```

### Buscar em seu Workspace

```bash
# Busca básica
ttr search "login"

# Buscar por tipo de entidade
ttr search "active" --entity-type project
```

### Consultar Entidades

```bash
# Consultar projetos ativos
ttr query --query "status = 'active'" --entity-type project
```

### Calcular Caminho Crítico

```bash
ttr task dependency summary --cpm
```

## Obtendo Ajuda

```bash
# Ajuda geral
ttr --help

# Ajuda específica de comando
ttr create --help
ttr list --help
```

## O que vem a seguir?

- Leia o [Guia de Configuração](./configuration.md) para configuração avançada
- Explore os [Guias do Usuário](#) para documentação detalhada de funcionalidades
- Consulte a [Referência CLI](#cli-reference.md) para todos os comandos
- Junte-se à comunidade para suporte e atualizações

---

**Feliz gerenciamento de projetos! 🚀**

