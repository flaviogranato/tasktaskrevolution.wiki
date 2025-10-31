# Aliases CLI

O TaskTaskRevolution fornece aliases convenientes para comandos comuns, seguindo a abordagem action-first estilo Hugo mantendo total compatibilidade reversa.

## Aliases Disponíveis

### Comandos Principais

| Alias | Comando Completo | Descrição |
|-------|------------------|-----------|
| `new` | `create` | Criar novas entidades (empresas, projetos, tarefas, recursos) |
| `ls` | `list` | Listar entidades (empresas, projetos, tarefas, recursos) |
| `edit` | `update` | Atualizar entidades existentes |
| `rm` | `delete` | Deletar entidades |
| `check` | `validate` | Validar sistema e integridade de dados |
| `q` | `query` | Consultar entidades com filtragem |
| `tmpl` | `template` | Gerenciamento de templates |

### Exemplos

#### Criando Entidades
```bash
# Usando aliases
ttr new company --name "Tech Corp" --code "TECH-001"
ttr new project --name "Web App" --company "TECH-001"
ttr new task --name "Login Feature" --project "WEB-APP"
ttr new resource --name "John Doe" --type "Developer" --email "john@example.com"

# Comandos originais ainda funcionam
ttr create company --name "Tech Corp" --code "TECH-001"
ttr create project --name "Web App" --company "TECH-001"
```

#### Listando Entidades
```bash
# Usando aliases
ttr ls companies
ttr ls projects --company "TECH-001"
ttr ls tasks --project "WEB-APP"
ttr ls resources --company "TECH-001"

# Comandos originais ainda funcionam
ttr list companies
ttr list projects --company "TECH-001"
```

#### Atualizando Entidades
```bash
# Usando aliases
ttr edit project --code "WEB-APP" --name "Updated Web App"
ttr edit task --code "TASK-001" --name "Updated Task"

# Comandos originais ainda funcionam
ttr update project --code "WEB-APP" --name "Updated Web App"
ttr update task --code "TASK-001" --name "Updated Task"
```

#### Deletando Entidades
```bash
# Usando aliases
ttr rm project --code "WEB-APP"
ttr rm task --code "TASK-001"
ttr rm resource --code "RES-001"

# Comandos originais ainda funcionam
ttr delete project --code "WEB-APP"
ttr delete task --code "TASK-001"
```

#### Validação
```bash
# Usando aliases
ttr check system
ttr check data-integrity
ttr check business-rules

# Comandos originais ainda funcionam
ttr validate system
ttr validate data-integrity
ttr validate business-rules
```

#### Consultando
```bash
# Usando aliases
ttr q --query "status:active" --entity-type "project"
ttr q --query "company:TECH-001" --entity-type "task"

# Comandos originais ainda funcionam
ttr query --query "status:active" --entity-type "project"
ttr query --query "company:TECH-001" --entity-type "task"
```

#### Templates
```bash
# Usando aliases
ttr tmpl list
ttr tmpl show --template "microservice"
ttr tmpl create --template "data-pipeline" --name "Analytics Pipeline"

# Comandos originais ainda funcionam
ttr template list
ttr template show --template "microservice"
ttr template create --template "data-pipeline" --name "Analytics Pipeline"
```

## Compatibilidade Reversa

Todos os aliases são totalmente compatíveis com versões anteriores. Você pode usar tanto o alias quanto o nome completo do comando de forma intercambiável. O sistema de ajuda reconhece ambas as formas:

```bash
# Ambos os comandos mostram a mesma ajuda
ttr new --help
ttr create --help

# Ambos os comandos funcionam identicamente
ttr ls projects
ttr list projects
```

## Benefícios

1. **Digitação Mais Rápida**: Comandos mais curtos para operações comuns
2. **Sintaxe Familiar**: Segue padrões CLI comuns (ls, rm, etc.)
3. **Action-First**: Comandos começam com a ação (new, ls, edit, rm)
4. **Compatibilidade Total**: Comandos originais continuam funcionando
5. **Consistente**: Todos os aliases seguem o mesmo padrão de nomenclatura

## Obtendo Ajuda

Você pode obter ajuda para qualquer comando usando tanto o alias quanto o nome completo:

```bash
# Obter ajuda para o comando create
ttr new --help
ttr create --help

# Obter ajuda para subcomandos específicos
ttr new company --help
ttr create company --help
```

