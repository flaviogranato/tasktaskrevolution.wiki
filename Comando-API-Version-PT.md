# Guia do Comando API Version

O comando `ttr api-version` fornece ferramentas para gerenciar e validar versões da API no TaskTaskRevolution. Este comando ajuda a garantir compatibilidade entre diferentes versões da API e auxilia na migração entre versões.

## Visão Geral

O TaskTaskRevolution usa um sistema de versionamento de API inspirado no Kubernetes/Backstage. Cada versão da API tem um contrato que define funcionalidades suportadas, funcionalidades depreciadas e regras de compatibilidade. O comando `ttr api-version` permite:

- Listar todas as versões de API disponíveis
- Obter informações detalhadas sobre uma versão específica
- Verificar compatibilidade entre versões
- Validar consultas contra versões específicas
- Gerar guias de migração

## Sintaxe do Comando

```bash
ttr api-version <subcomando> [opções]
```

## Subcomandos Disponíveis

### Listar Versões

Lista todas as versões de API disponíveis com suas funcionalidades suportadas.

```bash
ttr api-version list
```

**Exemplo de Saída:**
```
📋 Available API Versions:

🔹 v1.0.0 - 5 funcionalidades
   ✅ Basic query operations
   ✅ Company management
   ✅ Project management
   ✅ Task management
   ✅ Resource management

🔹 v1.1.0 - 7 funcionalidades
   ✅ Basic query operations
   ✅ Company management
   ✅ Project management
   ✅ Task management
   ✅ Resource management
   ✅ Timezone support
   ✅ Advanced filtering

📌 Current version: v1.1.0
📌 Minimum supported version: v1.0.0
```

### Informações da Versão

Obter informações detalhadas sobre uma versão específica da API.

```bash
ttr api-version info <versão>
```

**Argumentos:**
- `<versão>` - A versão da API (ex: `v1.0.0`, `v1.1.0`)

**Exemplo:**
```bash
ttr api-version info v1.1.0
```

**Exemplo de Saída:**
```
📊 Version Information v1.1.0

✅ Funcionalidades Suportadas:
   • Basic query operations
   • Company management
   • Project management
   • Task management
   • Resource management
   • Timezone support
   • Advanced filtering

⚠️  Funcionalidades Depreciadas:
   • (none)

📖 Migration Guide:
   No breaking changes from v1.0.0
```

### Verificar Compatibilidade

Verificar compatibilidade entre duas versões da API.

```bash
ttr api-version check <versão-solicitada> <versão-atual>
```

**Argumentos:**
- `<versão-solicitada>` - A versão da API solicitada
- `<versão-atual>` - A versão atual da API

**Exemplo:**
```bash
ttr api-version check v1.1.0 v1.0.0
```

**Exemplo de Saída:**
```
🔍 Compatibility Check

📥 Requested Version: v1.1.0
📤 Current Version: v1.0.0

✅ Compatible

🆕 Novas Funcionalidades:
   • Timezone support
   • Advanced filtering
```

**Exemplo de Incompatível:**
```
🔍 Compatibility Check

📥 Requested Version: v2.0.0
📤 Current Version: v1.1.0

❌ Incompatible

💥 Breaking Changes:
   • Query syntax has changed
   • Company structure updated
```

### Validar Consulta

Validar um arquivo JSON de consulta contra uma versão específica da API.

```bash
ttr api-version validate <versão> <arquivo-consulta>
```

**Argumentos:**
- `<versão>` - A versão da API para validar
- `<arquivo-consulta>` - Caminho para o arquivo JSON contendo a consulta

**Exemplo:**

1. Criar um arquivo de consulta (`query.json`):
```json
{
  "entity_type": "project",
  "filters": [
    {
      "field": "status",
      "operator": "equals",
      "value": "active"
    }
  ]
}
```

2. Validar contra a versão:
```bash
ttr api-version validate v1.1.0 query.json
```

**Exemplo de Saída:**
```
🔍 Query Validation against v1.1.0

✅ Query valid for this version
```

**Exemplo de Consulta Inválida:**
```
🔍 Query Validation against v1.0.0

❌ Query invalid for this version
   Erro: Timezone filters are not supported in v1.0.0
```

### Guia de Migração

Gerar um guia de migração entre duas versões da API.

```bash
ttr api-version migrate <de> <para>
```

**Argumentos:**
- `<de>` - Versão de origem da API
- `<para>` - Versão de destino da API

**Exemplo:**
```bash
ttr api-version migrate v1.0.0 v1.1.0
```

**Exemplo de Saída:**
```
📖 Migration Guide: v1.0.0 → v1.1.0

🔄 Version Changes:
   • Added timezone support in queries
   • Added advanced filtering options
   • No breaking changes

🆕 New Features Available:
   • Timezone support
   • Advanced filtering

📋 Specific Migration Guide:
   To migrate queries from v1.0.0 to v1.1.0:
   1. Update your queries to use timezone-aware dates
   2. You can now use advanced filtering with multiple operators
   3. No code changes required - fully backward compatible
```

## Casos de Uso

### Antes de Migrar para uma Nova Versão

```bash
# Verificar se sua versão atual é compatível com a nova versão
ttr api-version check v1.1.0 v1.0.0

# Obter guia de migração
ttr api-version migrate v1.0.0 v1.1.0
```

### Validando Consultas

Antes de implantar consultas em produção, valide-as contra sua versão de API alvo:

```bash
# Validar todas as consultas no seu projeto
for query in queries/*.json; do
  echo "Validating $query..."
  ttr api-version validate v1.1.0 "$query"
done
```

### Verificando Disponibilidade de Funcionalidades

```bash
# Verificar quais funcionalidades estão disponíveis em uma versão
ttr api-version info v1.1.0
```

## Integração com Manifests

O sistema de versionamento de API está integrado com manifestos YAML. Cada manifesto deve incluir um campo `apiVersion`:

```yaml
apiVersion: tasktaskrevolution.io/v1alpha1
kind: Project
metadata:
  name: "My Project"
  code: "PROJ-001"
# ...
```

Você pode usar `ttr migrate` para atualizar todos os manifestos para a versão mais recente da API:

```bash
ttr migrate api-version
```

## Documentação Relacionada

- [Política de Versionamento da API](./api-version-policy.md) - Política detalhada de versionamento
- [Guia de Migração](./migration-guide.md) - Procedimentos gerais de migração
- [Sistema de Consultas](./query-system.md) - Sintaxe e uso de consultas
- [Referência CLI](Referencia-CLI-PT) - Referência completa da CLI

## Troubleshooting

### Versão Não Encontrada

Se você receber um erro "Version not found":

```bash
# Listar todas as versões disponíveis
ttr api-version list

# Usar uma das versões listadas
```

### Validação de Consulta Falha

Se a validação de consulta falhar:

1. Verifique a mensagem de erro para problemas específicos
2. Use `ttr api-version info <versão>` para ver funcionalidades suportadas
3. Use `ttr api-version migrate` para ver mudanças necessárias

### Problemas de Compatibilidade

Se as versões forem incompatíveis:

1. Verifique mudanças que quebram compatibilidade: `ttr api-version migrate <de> <para>`
2. Revise o guia de migração para atualizações necessárias
3. Atualize seu código/consultas adequadamente

## Melhores Práticas

1. **Sempre valide consultas** antes de implantar em produção
2. **Verifique compatibilidade** antes de atualizar para uma nova versão
3. **Use guias de migração** ao mover entre versões
4. **Mantenha-se em versões suportadas** - verifique a versão mínima suportada
5. **Teste em desenvolvimento** antes de atualizar produção

## Exemplos

### Fluxo Completo de Migração

```bash
# 1. Verificar versão atual nos manifestos
grep "apiVersion" companies/*/projects/*/*.yaml | head -1

# 2. Verificar compatibilidade
ttr api-version check v1.1.0 v1.0.0

# 3. Obter guia de migração
ttr api-version migrate v1.0.0 v1.1.0 > migration-guide.txt

# 4. Validar consultas existentes
for query in queries/*.json; do
  ttr api-version validate v1.1.0 "$query"
done

# 5. Atualizar manifestos
ttr migrate api-version
```

### Validando Múltiplas Consultas

```bash
#!/bin/bash
# validate-all-queries.sh

VERSION="v1.1.0"
FAILED=0

for query_file in queries/*.json; do
  if ! ttr api-version validate "$VERSION" "$query_file" > /dev/null 2>&1; then
    echo "❌ $query_file failed validation"
    FAILED=$((FAILED + 1))
  else
    echo "✅ $query_file is valid"
  fi
done

if [ $FAILED -eq 0 ]; then
  echo "All queries are valid for $VERSION"
  exit 0
else
  echo "$FAILED query(s) failed validation"
  exit 1
fi
```

---

**Versão:** v0.7.0  
**Última Atualização:** 2025-01-31

