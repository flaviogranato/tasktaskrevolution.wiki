# Guia de Templates

Este guia explica como usar templates de projeto no TaskTaskRevolution para criar rapidamente novos projetos com estrutura, tarefas e recursos predefinidos.

> **Documentação Relacionada:**
> - [Gestão de Projetos](./project-management.md) - Gerenciando projetos
> - [Gestão de Tarefas](./task-management.md) - Gerenciando tarefas
> - [Gestão de Recursos](./resource-management.md) - Gerenciando recursos

## Visão Geral

Templates no TaskTaskRevolution permitem criar estruturas de projetos padronizadas com:
- Configurações de projeto predefinidas
- Hierarquias e dependências de tarefas
- Atribuições de recursos
- Definições de fases
- Variáveis customizáveis

Templates são armazenados no diretório `templates/projects/` como arquivos YAML e podem ser usados para inicializar rapidamente novos projetos com estrutura consistente.

## Uso Básico

### Listar Templates Disponíveis

Visualizar todos os templates disponíveis:

```bash
# Listar todos os templates
ttr template list
```

**Saída:**
```
Available templates:
  - web-app: Web application project template
  - api-project: REST API development template
  - mobile-app: Mobile application template
```

### Mostrar Detalhes do Template

Visualizar informações detalhadas sobre um template específico:

```bash
# Mostrar detalhes do template incluindo variáveis
ttr template show --name web-app
```

**Saída:**
```
Template: web-app
Description: Web application project template
Version: 1.0.0
Category: web-development
Tags: ["web", "frontend", "backend"]
Variables:
  - project_name: Project display name (string)
  - team_size: Number of team members (number)
  - database_type: Database technology (string)
```

### Criar Projeto a Partir de Template

Criar um novo projeto usando um template:

```bash
# Criar projeto a partir de template
ttr template create \
  --template web-app \
  --name "My Web Application" \
  --code WEB-APP-001 \
  --company TECH-001
```

### Usando Variáveis de Template

Passar parâmetros customizados para templates:

```bash
# Criar projeto com variáveis de template
ttr template create \
  --template web-app \
  --name "E-commerce Platform" \
  --code ECOM-001 \
  --company TECH-001 \
  --params team_size=5,database_type=postgresql,framework=react
```

## Estrutura de Template

Templates são arquivos YAML com a seguinte estrutura:

```yaml
metadata:
  name: "web-app"
  description: "Web application project template"
  version: "1.0.0"
  tags:
    - "web"
    - "frontend"
    - "backend"
  category: "web-development"

spec:
  project:
    name: "{{project_name}}"
    description: "{{project_description}}"
    start_date: "2024-01-01"
    end_date: "2024-12-31"
    timezone: "UTC"
  
  resources:
    - name: "{{team_lead_name}}"
      type: "Tech Lead"
      skills:
        - "leadership"
        - "architecture"
      capacity: 8
    - name: "Developer"
      type: "Developer"
      skills:
        - "programming"
      capacity: 8
  
  tasks:
    - name: "Setup Project"
      description: "Initialize project structure"
      priority: "High"
      category: "setup"
      estimated_hours: 16
      dependencies: []
    - name: "Implement Feature"
      description: "Develop core feature"
      priority: "Medium"
      category: "development"
      estimated_hours: 40
      dependencies:
        - "Setup Project"
  
  phases:
    - name: "Phase 1: Setup"
      duration: 2  # weeks
      tasks:
        - "Setup Project"
    - name: "Phase 2: Development"
      duration: 4  # weeks
      tasks:
        - "Implement Feature"
  
  variables:
    project_name:
      type: "string"
      required: true
      description: "Project display name"
      example: "My Web Application"
    team_size:
      type: "number"
      required: false
      description: "Number of team members"
      example: "5"
      default: "3"
    database_type:
      type: "string"
      required: false
      description: "Database technology"
      example: "postgresql"
      default: "sqlite"
```

## Variáveis de Template

### Tipos de Variáveis

Templates suportam diferentes tipos de variáveis:

- **string**: Valores de texto
- **number**: Valores numéricos
- **boolean**: Valores verdadeiro/falso
- **date**: Valores de data

### Propriedades de Variáveis

Cada variável pode ter:
- `type`: Tipo de variável (string, number, boolean, date)
- `required`: Se a variável deve ser fornecida
- `description`: Para que a variável é usada
- `example`: Valor de exemplo
- `default`: Valor padrão se não fornecido

### Usando Variáveis em Templates

Variáveis são referenciadas usando sintaxe `{{variable_name}}`:

```yaml
spec:
  project:
    name: "{{project_name}}"  # Será substituído com valor real
    description: "{{project_description}}"
```

### Fornecendo Valores de Variáveis

Passar variáveis usando `--params`:

```bash
# Variável única
ttr template create \
  --template web-app \
  --name "My App" \
  --code APP-001 \
  --company COMP-001 \
  --params team_size=5

# Múltiplas variáveis
ttr template create \
  --template web-app \
  --name "My App" \
  --code APP-001 \
  --company COMP-001 \
  --params team_size=5,database_type=postgresql,framework=react

# Variáveis com espaços (usar aspas no shell)
ttr template create \
  --template web-app \
  --name "My App" \
  --code APP-001 \
  --company COMP-001 \
  --params "project_description=My awesome web application"
```

## Categorias de Templates

### Templates de Desenvolvimento Web

Templates para aplicações web:
- `web-app`: Aplicação web full-stack
- `api-project`: Desenvolvimento de API REST
- `frontend-only`: Projeto apenas frontend
- `backend-only`: Projeto apenas backend

### Templates de Desenvolvimento Mobile

Templates para aplicações mobile:
- `mobile-app`: Template de aplicação mobile
- `ios-app`: Template específico iOS
- `android-app`: Template específico Android

### Templates de Data Science

Templates para projetos de data science:
- `ml-project`: Projeto de machine learning
- `data-analysis`: Projeto de análise de dados

## Criando Templates Customizados

### Localização de Templates

Colocar arquivos de template no diretório `templates/projects/`:

```
templates/
  projects/
    web-app.yaml
    api-project.yaml
    custom-template.yaml
```

### Nomenclatura de Templates

- Usar nomes em minúsculas com hífens
- Nomes descritivos que indiquem propósito
- Corresponder nome do arquivo com nome em metadata

### Exemplo de Template

Criar um template customizado simples:

```yaml
# templates/projects/my-template.yaml
metadata:
  name: "my-template"
  description: "My custom project template"
  version: "1.0.0"
  tags: ["custom", "example"]
  category: "custom"

spec:
  project:
    name: "{{project_name}}"
    description: "{{project_description}}"
    start_date: "2024-01-01"
    end_date: "2024-12-31"
    timezone: "UTC"
  
  tasks:
    - name: "Initial Task"
      description: "First task in project"
      priority: "High"
      category: "setup"
      estimated_hours: 8
      dependencies: []
  
  variables:
    project_name:
      type: "string"
      required: true
      description: "Name of the project"
      example: "My Project"
    project_description:
      type: "string"
      required: false
      description: "Project description"
      example: "A description of my project"
      default: "No description provided"
```

## Uso Avançado

### Herança de Templates

Embora não suportado diretamente, você pode:
1. Criar templates base com estrutura comum
2. Criar templates especializados que referenciam templates base
3. Copiar e modificar templates existentes

### Validação de Templates

Templates são automaticamente validados quando:
- Listando templates
- Mostrando detalhes de templates
- Criando a partir de template

Verificações de validação:
- Campos obrigatórios presentes
- Referências de variáveis válidas
- Dependências de tarefas existem
- Tipos de recursos válidos

### Versionamento de Templates

Templates incluem informações de versão:
- Usar versionamento semântico (major.minor.patch)
- Atualizar versão ao fazer mudanças que quebram compatibilidade
- Documentar mudanças na descrição do template

## Melhores Práticas

1. **Usar Nomes Descritivos**: Nomes de templates devem indicar claramente o propósito
2. **Documentar Variáveis**: Fornecer descrições e exemplos claros
3. **Definir Padrões**: Fornecer valores padrão para variáveis opcionais
4. **Testar Templates**: Testar templates antes de usar em produção
5. **Controle de Versão**: Rastrear mudanças de templates em controle de versão
6. **Reutilizar Estruturas Comuns**: Criar templates base para padrões comuns

## Troubleshooting

### Problemas Comuns

**Erro "Template não encontrado":**
- Verificar template existe no diretório `templates/projects/`
- Verificar nome do template corresponde ao nome do arquivo (sem extensão .yaml)
- Garantir arquivo de template é YAML válido

**Erro "Variável não fornecida":**
- Verificar variáveis obrigatórias são fornecidas
- Verificar nomes de variáveis correspondem à definição do template
- Usar `--params` para fornecer valores

**Erro "Validação de template falhou":**
- Verificar sintaxe YAML é válida
- Verificar campos obrigatórios estão presentes
- Garantir referências de variáveis estão corretas
- Verificar dependências de tarefas referenciam tarefas existentes

**Erro "Criação de projeto falhou":**
- Verificar código de empresa existe
- Verificar código de projeto é único
- Garantir variáveis de template estão formatadas corretamente
- Verificar permissões de arquivo

## Exemplos

### Criando um Projeto de Aplicação Web

```bash
# Listar templates disponíveis
ttr template list

# Visualizar detalhes do template
ttr template show --name web-app

# Criar projeto com todas as variáveis
ttr template create \
  --template web-app \
  --name "E-commerce Platform" \
  --code ECOM-001 \
  --company TECH-001 \
  --params team_size=6,database_type=postgresql,framework=nextjs

# Verificar projeto criado
ttr list projects --company TECH-001
ttr list tasks --project ECOM-001 --company TECH-001
```

### Criando Múltiplos Projetos a Partir de Template

```bash
# Criar múltiplos projetos similares
for env in dev staging production; do
  ttr template create \
    --template api-project \
    --name "API $env" \
    --code "API-$env" \
    --company TECH-001 \
    --params environment=$env
done
```

### Fluxo de Trabalho de Template Customizado

```bash
# 1. Criar arquivo de template customizado
cat > templates/projects/my-custom.yaml << EOF
metadata:
  name: "my-custom"
  description: "My custom template"
  version: "1.0.0"
  tags: ["custom"]
  category: "custom"
spec:
  project:
    name: "{{project_name}}"
    start_date: "2024-01-01"
    end_date: "2024-12-31"
  tasks:
    - name: "Custom Task"
      priority: "High"
      estimated_hours: 8
  variables:
    project_name:
      type: "string"
      required: true
EOF

# 2. Listar para verificar
ttr template list

# 3. Usar o template
ttr template create \
  --template my-custom \
  --name "My Project" \
  --code PROJ-001 \
  --company TECH-001 \
  --params project_name="My Custom Project"
```

---

**Veja Também:**
- [Gestão de Projetos](./project-management.md) - Gerenciando projetos criados
- [Gestão de Tarefas](./task-management.md) - Gerenciando tarefas de templates
- [Gestão de Recursos](./resource-management.md) - Gerenciando recursos de templates

