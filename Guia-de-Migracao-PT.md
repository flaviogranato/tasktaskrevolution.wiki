# Guia de Migração

## Visão Geral

Este guia fornece instruções passo a passo para migrar manifestos do TaskTaskRevolution entre versões da API.

## Início Rápido

### Migração Automática

A maneira mais fácil de migrar seus manifestos é usar a ferramenta de migração integrada:

```bash
# Migrar todos os manifestos no diretório atual
ttr migrate manifests

# Migrar arquivo específico
ttr migrate manifests --file company.yaml

# Forçar migração (sobrescrever arquivos existentes)
ttr migrate manifests --force

# Dry run (mostrar o que seria migrado)
ttr migrate manifests --dry-run
```

### Migração Manual

Para cenários complexos ou quando você precisa de mais controle, siga as etapas de migração manual abaixo.

## Cenários de Migração

### Cenário 1: Migração de Alpha para Beta

#### Passo 1: Fazer Backup dos Manifestos

```bash
# Criar diretório de backup
mkdir -p backup/$(date +%Y%m%d)

# Copiar todos os manifestos
cp -r companies/ backup/$(date +%Y%m%d)/
cp -r projects/ backup/$(date +%Y%m%d)/
cp -r resources/ backup/$(date +%Y%m%d)/
cp -r tasks/ backup/$(date +%Y%m%d)/
```

#### Passo 2: Atualizar Versão da API

```bash
# Atualizar todos os arquivos YAML
find . -name "*.yaml" -exec sed -i 's/tasktaskrevolution.io\/v1alpha1/tasktaskrevolution.io\/v1beta1/g' {} \;
```

#### Passo 3: Adicionar Novos Campos

Para cada tipo de manifesto, adicione os novos campos:

**Manifesto de Empresa:**
```yaml
# Antes
apiVersion: tasktaskrevolution.io/v1alpha1
kind: Company
metadata:
  id: "123"
  code: "COMP-001"
  name: "Company Name"
spec:
  description: "Company description"

# Depois
apiVersion: tasktaskrevolution.io/v1beta1
kind: Company
metadata:
  id: "123"
  code: "COMP-001"
  name: "Company Name"
  labels: {}  # Novo campo
  annotations: {}  # Novo campo
  namespace: "default"  # Novo campo
spec:
  description: "Company description"
```

**Manifesto de Projeto:**
```yaml
# Antes
apiVersion: tasktaskrevolution.io/v1alpha1
kind: Project
metadata:
  id: "456"
  code: "PROJ-001"
  name: "Project Name"
spec:
  status: "Planned"

# Depois
apiVersion: tasktaskrevolution.io/v1beta1
kind: Project
metadata:
  id: "456"
  code: "PROJ-001"
  name: "Project Name"
  labels: {}  # Novo campo
  annotations: {}  # Novo campo
  namespace: "default"  # Novo campo
spec:
  status: "Planned"
```

**Manifesto de Recurso:**
```yaml
# Antes
apiVersion: tasktaskrevolution.io/v1alpha1
kind: Resource
metadata:
  id: "789"
  code: "RES-001"
  name: "Resource Name"
  email: "resource@example.com"
  resourceType: "Developer"
spec:
  scope: "Company"

# Depois
apiVersion: tasktaskrevolution.io/v1beta1
kind: Resource
metadata:
  id: "789"
  code: "RES-001"
  name: "Resource Name"
  email: "resource@example.com"
  resourceType: "Developer"
  labels: {}  # Novo campo
  annotations: {}  # Novo campo
  namespace: "default"  # Novo campo
spec:
  scope: "Company"
```

**Manifesto de Tarefa:**
```yaml
# Antes
apiVersion: tasktaskrevolution.io/v1alpha1
kind: Task
metadata:
  id: "101"
  code: "TASK-001"
  name: "Task Name"
spec:
  projectCode: "PROJ-001"
  status: "Planned"

# Depois
apiVersion: tasktaskrevolution.io/v1beta1
kind: Task
metadata:
  id: "101"
  code: "TASK-001"
  name: "Task Name"
  labels: {}  # Novo campo
  annotations: {}  # Novo campo
  namespace: "default"  # Novo campo
spec:
  projectCode: "PROJ-001"
  status: "Planned"
```

#### Passo 4: Validar Migração

```bash
# Validar todos os manifestos
ttr validate

# Verificar manifesto específico
ttr validate --file company.yaml
```

### Cenário 2: Migração de Beta para Stable

#### Passo 1: Atualizar Versão da API

```bash
# Atualizar todos os arquivos YAML
find . -name "*.yaml" -exec sed -i 's/tasktaskrevolution.io\/v1beta1/tasktaskrevolution.io\/v1/g' {} \;
```

#### Passo 2: Remover Campos Deprecados

Verifique campos deprecados e remova-os:

```yaml
# Remover campos deprecados
metadata:
  # Remover quaisquer campos marcados como deprecados
  # Manter apenas campos estáveis
```

#### Passo 3: Validar Migração

```bash
# Validar todos os manifestos
ttr validate

# Executar testes abrangentes
ttr test
```

## Problemas Comuns de Migração

### Problema 1: Campos Obrigatórios Faltando

**Erro**: `Missing required field 'labels'`

**Solução**: Adicionar o campo faltante:

```yaml
metadata:
  labels: {}  # Adicionar labels vazias
  annotations: {}  # Adicionar annotations vazias
  namespace: "default"  # Adicionar namespace padrão
```

### Problema 2: Tipos de Campo Inválidos

**Erro**: `Invalid field type for 'labels'`

**Solução**: Garantir tipos de campo corretos:

```yaml
metadata:
  labels: {}  # Deve ser objeto, não string
  annotations: {}  # Deve ser objeto, não string
  namespace: "default"  # Deve ser string, não objeto
```

### Problema 3: Campos Deprecados

**Erro**: `Field 'oldField' is deprecated`

**Solução**: Substituir por novo campo:

```yaml
# Antes
spec:
  oldField: "value"

# Depois
spec:
  newField: "value"  # Usar novo nome de campo
```

## Scripts de Migração

### Script Bash para Alpha para Beta

```bash
#!/bin/bash
# migrate-alpha-to-beta.sh

echo "Iniciando migração de v1alpha1 para v1beta1..."

# Backup
echo "Criando backup..."
mkdir -p backup/$(date +%Y%m%d)
cp -r companies/ backup/$(date +%Y%m%d)/
cp -r projects/ backup/$(date +%Y%m%d)/
cp -r resources/ backup/$(date +%Y%m%d)/
cp -r tasks/ backup/$(date +%Y%m%d)/

# Atualizar versão da API
echo "Atualizando versão da API..."
find . -name "*.yaml" -exec sed -i 's/tasktaskrevolution.io\/v1alpha1/tasktaskrevolution.io\/v1beta1/g' {} \;

# Adicionar novos campos aos manifestos de Company
echo "Adicionando novos campos aos manifestos de Company..."
find companies/ -name "*.yaml" -exec sed -i '/^  name:.*/a\  labels: {}\n  annotations: {}\n  namespace: "default"' {} \;

# Adicionar novos campos aos manifestos de Project
echo "Adicionando novos campos aos manifestos de Project..."
find projects/ -name "*.yaml" -exec sed -i '/^  name:.*/a\  labels: {}\n  annotations: {}\n  namespace: "default"' {} \;

# Adicionar novos campos aos manifestos de Resource
echo "Adicionando novos campos aos manifestos de Resource..."
find resources/ -name "*.yaml" -exec sed -i '/^  resourceType:.*/a\  labels: {}\n  annotations: {}\n  namespace: "default"' {} \;

# Adicionar novos campos aos manifestos de Task
echo "Adicionando novos campos aos manifestos de Task..."
find tasks/ -name "*.yaml" -exec sed -i '/^  name:.*/a\  labels: {}\n  annotations: {}\n  namespace: "default"' {} \;

# Validar
echo "Validando migração..."
ttr validate

echo "Migração concluída!"
```

### Script Python para Migrações Complexas

```python
#!/usr/bin/env python3
# migrate_manifests.py

import os
import yaml
import shutil
from datetime import datetime

def backup_manifests():
    """Criar backup de todos os manifestos"""
    backup_dir = f"backup/{datetime.now().strftime('%Y%m%d')}"
    os.makedirs(backup_dir, exist_ok=True)
    
    for dir_name in ['companies', 'projects', 'resources', 'tasks']:
        if os.path.exists(dir_name):
            shutil.copytree(dir_name, f"{backup_dir}/{dir_name}")

def migrate_company_manifest(file_path):
    """Migrar manifesto de empresa de alpha para beta"""
    with open(file_path, 'r') as f:
        manifest = yaml.safe_load(f)
    
    # Atualizar versão da API
    manifest['apiVersion'] = 'tasktaskrevolution.io/v1beta1'
    
    # Adicionar novos campos ao metadata
    if 'metadata' not in manifest:
        manifest['metadata'] = {}
    
    if 'labels' not in manifest['metadata']:
        manifest['metadata']['labels'] = {}
    if 'annotations' not in manifest['metadata']:
        manifest['metadata']['annotations'] = {}
    if 'namespace' not in manifest['metadata']:
        manifest['metadata']['namespace'] = 'default'
    
    # Escrever de volta
    with open(file_path, 'w') as f:
        yaml.dump(manifest, f, default_flow_style=False)

def migrate_project_manifest(file_path):
    """Migrar manifesto de projeto de alpha para beta"""
    with open(file_path, 'r') as f:
        manifest = yaml.safe_load(f)
    
    # Atualizar versão da API
    manifest['apiVersion'] = 'tasktaskrevolution.io/v1beta1'
    
    # Adicionar novos campos ao metadata
    if 'metadata' not in manifest:
        manifest['metadata'] = {}
    
    if 'labels' not in manifest['metadata']:
        manifest['metadata']['labels'] = {}
    if 'annotations' not in manifest['metadata']:
        manifest['metadata']['annotations'] = {}
    if 'namespace' not in manifest['metadata']:
        manifest['metadata']['namespace'] = 'default'
    
    # Escrever de volta
    with open(file_path, 'w') as f:
        yaml.dump(manifest, f, default_flow_style=False)

def migrate_resource_manifest(file_path):
    """Migrar manifesto de recurso de alpha para beta"""
    with open(file_path, 'r') as f:
        manifest = yaml.safe_load(f)
    
    # Atualizar versão da API
    manifest['apiVersion'] = 'tasktaskrevolution.io/v1beta1'
    
    # Adicionar novos campos ao metadata
    if 'metadata' not in manifest:
        manifest['metadata'] = {}
    
    if 'labels' not in manifest['metadata']:
        manifest['metadata']['labels'] = {}
    if 'annotations' not in manifest['metadata']:
        manifest['metadata']['annotations'] = {}
    if 'namespace' not in manifest['metadata']:
        manifest['metadata']['namespace'] = 'default'
    
    # Escrever de volta
    with open(file_path, 'w') as f:
        yaml.dump(manifest, f, default_flow_style=False)

def migrate_task_manifest(file_path):
    """Migrar manifesto de tarefa de alpha para beta"""
    with open(file_path, 'r') as f:
        manifest = yaml.safe_load(f)
    
    # Atualizar versão da API
    manifest['apiVersion'] = 'tasktaskrevolution.io/v1beta1'
    
    # Adicionar novos campos ao metadata
    if 'metadata' not in manifest:
        manifest['metadata'] = {}
    
    if 'labels' not in manifest['metadata']:
        manifest['metadata']['labels'] = {}
    if 'annotations' not in manifest['metadata']:
        manifest['metadata']['annotations'] = {}
    if 'namespace' not in manifest['metadata']:
        manifest['metadata']['namespace'] = 'default'
    
    # Escrever de volta
    with open(file_path, 'w') as f:
        yaml.dump(manifest, f, default_flow_style=False)

def main():
    """Função principal de migração"""
    print("Iniciando migração de v1alpha1 para v1beta1...")
    
    # Criar backup
    backup_manifests()
    print("Backup criado")
    
    # Migrar manifestos de empresa
    for root, dirs, files in os.walk('companies'):
        for file in files:
            if file.endswith('.yaml'):
                file_path = os.path.join(root, file)
                migrate_company_manifest(file_path)
                print(f"Migrado: {file_path}")
    
    # Migrar manifestos de projeto
    for root, dirs, files in os.walk('projects'):
        for file in files:
            if file.endswith('.yaml'):
                file_path = os.path.join(root, file)
                migrate_project_manifest(file_path)
                print(f"Migrado: {file_path}")
    
    # Migrar manifestos de recurso
    for root, dirs, files in os.walk('resources'):
        for file in files:
            if file.endswith('.yaml'):
                file_path = os.path.join(root, file)
                migrate_resource_manifest(file_path)
                print(f"Migrado: {file_path}")
    
    # Migrar manifestos de tarefa
    for root, dirs, files in os.walk('tasks'):
        for file in files:
            if file.endswith('.yaml'):
                file_path = os.path.join(root, file)
                migrate_task_manifest(file_path)
                print(f"Migrado: {file_path}")
    
    print("Migração concluída!")

if __name__ == "__main__":
    main()
```

## Testar Migração

### Testes Pré-Migração

```bash
# Validar estado atual
ttr validate

# Executar testes
ttr test

# Verificar campos deprecados
ttr validate --check-deprecated
```

### Testes Pós-Migração

```bash
# Validar manifestos migrados
ttr validate

# Executar testes abrangentes
ttr test

# Verificar quaisquer problemas
ttr validate --strict
```

## Procedimentos de Rollback

### Rollback Automático

```bash
# Restaurar do backup
cp -r backup/20240101/* .

# Validar rollback
ttr validate
```

### Rollback Manual

1. **Parar todas as operações**
2. **Restaurar do backup**
3. **Validar estado restaurado**
4. **Retomar operações**

## Melhores Práticas

### Antes da Migração

1. **Sempre fazer backup** dos seus manifestos
2. **Testar em ambiente de desenvolvimento** primeiro
3. **Revisar mudanças que quebram compatibilidade**
4. **Planejar janela de migração**
5. **Notificar stakeholders**

### Durante a Migração

1. **Usar modo dry-run** primeiro
2. **Migrar em lotes** se conjunto de dados grande
3. **Monitorar erros**
4. **Validar cada etapa**
5. **Manter backups acessíveis**

### Após a Migração

1. **Validar todos os manifestos**
2. **Executar testes abrangentes**
3. **Monitorar comportamento do sistema**
4. **Documentar quaisquer problemas**
5. **Atualizar documentação**

## Troubleshooting

### Problemas Comuns

1. **Campos faltando**: Adicionar campos obrigatórios
2. **Tipos inválidos**: Corrigir tipos de campos
3. **Campos deprecados**: Substituir por novos campos
4. **Erros de validação**: Verificar requisitos de campos
5. **Problemas de performance**: Otimizar grandes conjuntos de dados

### Obtendo Ajuda

- **Documentação**: [docs.tasktaskrevolution.io](https://docs.tasktaskrevolution.io)
- **Issues**: [GitHub Issues](https://github.com/tasktaskrevolution/issues)
- **Discussions**: [GitHub Discussions](https://github.com/tasktaskrevolution/discussions)
- **Email**: support@tasktaskrevolution.io

## Conclusão

A migração entre versões da API é um processo crítico que requer planejamento cuidadoso e execução. Siga as etapas neste guia para garantir uma experiência de migração suave.

Lembre-se de sempre fazer backup dos seus dados e testar completamente antes de aplicar mudanças em ambientes de produção.

