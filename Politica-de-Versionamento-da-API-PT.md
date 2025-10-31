# Política de Versionamento da API e Compatibilidade

Este documento define a política de versionamento para manifestos do TaskTaskRevolution e como gerenciar mudanças que quebram compatibilidade.

## Visão Geral

O TaskTaskRevolution segue um esquema de versionamento inspirado no Kubernetes/Backstage para todos os tipos de manifestos. Isso garante consistência em toda a plataforma e fornece caminhos claros de migração para mudanças que quebram compatibilidade.

## Esquema de Versionamento

### Versão Atual
Todos os manifestos atualmente usam:
```yaml
apiVersion: tasktaskrevolution.io/v1alpha1
```

### Formato de Versão
A versão segue o padrão: `tasktaskrevolution.io/v{major}{stability}{minor}`

- **Major**: Incrementado para mudanças que quebram compatibilidade
- **Stability**: 
  - `alpha` - Recursos experimentais, podem ter mudanças que quebram compatibilidade
  - `beta` - Recursos estáveis, compatíveis com versões anteriores dentro da versão major
  - `stable` - Pronto para produção, totalmente estável
- **Minor**: Incrementado para adições compatíveis com versões anteriores

### Ciclo de Vida da Versão

#### v1alpha1 (Atual)
- **Status**: Ativo
- **Estabilidade**: Alpha
- **Mudanças que Quebram Compatibilidade**: Permitidas
- **Aviso de Deprecação**: 6 meses antes da remoção
- **Caminho de Migração**: Migração manual necessária

#### v1beta1 (Planejado)
- **Status**: Planejado
- **Estabilidade**: Beta
- **Mudanças que Quebram Compatibilidade**: Não permitidas dentro da versão major
- **Aviso de Deprecação**: 12 meses antes da remoção
- **Caminho de Migração**: Ferramentas de migração automatizada fornecidas

#### v1stable (Futuro)
- **Status**: Futuro
- **Estabilidade**: Estável
- **Mudanças que Quebram Compatibilidade**: Não permitidas dentro da versão major
- **Aviso de Deprecação**: 24 meses antes da remoção
- **Caminho de Migração**: Ferramentas de migração automatizada fornecidas

## Tipos de Manifestos

Todos os tipos de manifestos seguem a mesma política de versionamento:

### Manifesto de Empresa
```yaml
apiVersion: tasktaskrevolution.io/v1alpha1
kind: Company
metadata:
  name: "tech-corp"
  code: "TECH-001"
spec:
  # ... especificação da empresa
```

### Manifesto de Projeto
```yaml
apiVersion: tasktaskrevolution.io/v1alpha1
kind: Project
metadata:
  name: "web-application"
  code: "WEB-APP"
  companyCode: "TECH-001"
spec:
  # ... especificação do projeto
```

### Manifesto de Recurso
```yaml
apiVersion: tasktaskrevolution.io/v1alpha1
kind: Resource
metadata:
  name: "john-doe"
  code: "DEV-001"
  resourceType: "Developer"
spec:
  # ... especificação do recurso
```

### Manifesto de Tarefa
```yaml
apiVersion: tasktaskrevolution.io/v1alpha1
kind: Task
metadata:
  name: "login-implementation"
  code: "TASK-001"
  projectCode: "WEB-APP"
spec:
  # ... especificação da tarefa
```

### Manifesto de Config
```yaml
apiVersion: tasktaskrevolution.io/v1alpha1
kind: Config
metadata:
  name: "default"
spec:
  # ... especificação da configuração
```

## Política de Mudanças que Quebram Compatibilidade

### O que Constitui uma Mudança que Quebra Compatibilidade

1. **Remoção de Campo**: Remover qualquer campo de spec ou metadata
2. **Mudança de Tipo de Campo**: Alterar o tipo de um campo existente
3. **Adição de Campo Obrigatório**: Tornar um campo opcional obrigatório
4. **Remoção de Valor de Enum**: Remover valores de campos enum
5. **Mudança de Valor Padrão**: Alterar valores padrão para campos
6. **Mudança de Regra de Validação**: Tornar regras de validação mais estritas

### O que NÃO Constitui uma Mudança que Quebra Compatibilidade

1. **Adição de Novo Campo**: Adicionar novos campos opcionais
2. **Novos Valores de Enum**: Adicionar novos valores a enums existentes
3. **Novas Regras de Validação**: Adicionar novas regras de validação opcionais
4. **Atualizações de Documentação**: Atualizar descrições de campos ou exemplos
5. **Adição de Valor Padrão**: Adicionar valores padrão para novos campos

## Estratégia de Migração

### Ferramentas de Migração Automatizada

O TaskTaskRevolution fornece ferramentas de migração para atualizações de versão:

```bash
# Migrar todos os manifestos para uma nova versão
ttr migrate --from v1alpha1 --to v1beta1

# Migrar tipo de manifesto específico
ttr migrate --from v1alpha1 --to v1beta1 --kind Project

# Dry run para ver o que seria migrado
ttr migrate --from v1alpha1 --to v1beta1 --dry-run

# Migrar arquivo específico
ttr migrate --from v1alpha1 --to v1beta1 --file company.yaml
```

### Migração Manual

Para mudanças que quebram compatibilidade complexas, migração manual pode ser necessária:

1. **Revisar Mudanças que Quebram Compatibilidade**: Verificar o changelog para mudanças que quebram compatibilidade
2. **Atualizar Manifestos**: Modificar manifestos de acordo com novo schema
3. **Validar Mudanças**: Executar validação para garantir correção
4. **Testar Migração**: Testar com uma cópia dos seus dados primeiro

### Exemplos de Migração

#### Exemplo 1: Renomeação de Campo (Mudança que Quebra Compatibilidade)
```yaml
# v1alpha1
apiVersion: tasktaskrevolution.io/v1alpha1
kind: Project
spec:
  projectName: "Web App"  # Nome antigo do campo

# v1beta1
apiVersion: tasktaskrevolution.io/v1beta1
kind: Project
spec:
  name: "Web App"  # Novo nome do campo
```

#### Exemplo 2: Novo Campo Opcional (Não Quebra Compatibilidade)
```yaml
# v1alpha1
apiVersion: tasktaskrevolution.io/v1alpha1
kind: Project
spec:
  name: "Web App"

# v1beta1 (compatível com versões anteriores)
apiVersion: tasktaskrevolution.io/v1beta1
kind: Project
spec:
  name: "Web App"
  description: "A web application project"  # Novo campo opcional
```

## Matriz de Compatibilidade

| Tipo de Manifesto | v1alpha1 | v1beta1 | v1stable |
|-------------------|----------|---------|----------|
| Company           | ✅       | 🔄      | ⏳       |
| Project           | ✅       | 🔄      | ⏳       |
| Resource          | ✅       | 🔄      | ⏳       |
| Task              | ✅       | 🔄      | ⏳       |
| Config            | ✅       | 🔄      | ⏳       |

Legenda:
- ✅ Suportado
- 🔄 Planejado
- ⏳ Futuro

## Melhores Práticas

### Para Autores de Manifestos

1. **Usar Última Versão**: Sempre use a última versão estável ao criar novos manifestos
2. **Validar Antes de Implantar**: Execute validação antes de fazer commit de manifestos
3. **Testar Migrações**: Teste scripts de migração com cópias de dados de produção
4. **Documentar Dependências**: Documente quaisquer dependências em versões específicas

### Para Desenvolvedores de Ferramentas

1. **Suportar Múltiplas Versões**: Ferramentas devem suportar múltiplas versões da API
2. **Degradação Graciosa**: Trate campos desconhecidos de forma graciosa
3. **Mensagens de Erro Claras**: Forneça mensagens de erro claras para incompatibilidades de versão
4. **Sugestões de Migração**: Sugira caminhos de migração ao encontrar versões antigas

### Para Pipelines CI/CD

1. **Validação de Versão**: Valide versões da API em pipelines CI
2. **Verificações de Migração**: Verifique migrações disponíveis
3. **Testes de Compatibilidade**: Teste com múltiplas versões da API
4. **Migração Automatizada**: Automatize migração sempre que possível

## Linha do Tempo de Deprecação

### Deprecação v1alpha1 (Exemplo)

| Fase | Linha do Tempo | Ação Necessária |
|------|---------------|-----------------|
| Anúncio | T-6 meses | Planejar migração para v1beta1 |
| Deprecação Suave | T-3 meses | Iniciar migração, avisos mostrados |
| Deprecação Dura | T-1 mês | Migração necessária, erros mostrados |
| Remoção | T-0 | v1alpha1 não é mais suportado |

## Troubleshooting

### Problemas Comuns

1. **Incompatibilidade de Versão**: Certifique-se de que todos os manifestos usam a mesma versão da API
2. **Falhas de Migração**: Verifique campos customizados que precisam de migração manual
3. **Erros de Validação**: Execute validação para identificar problemas de schema
4. **Compatibilidade de Ferramentas**: Atualize ferramentas para suportar novas versões da API

### Obtendo Ajuda

- **Documentação**: Verifique este documento e documentação de schemas
- **Guia de Migração**: Veja guias de migração específicos para cada versão
- **Comunidade**: Faça perguntas nos fóruns da comunidade
- **Issues**: Reporte bugs e solicite funcionalidades via GitHub issues

## Roadmap Futuro

### Versões Planejadas

- **v1beta1**: Q2 2024 - Estabilidade beta, migrações automatizadas
- **v1stable**: Q4 2024 - Estabilidade de produção, suporte de longo prazo
- **v2alpha1**: Q2 2025 - Próxima versão major com novos recursos

### Roadmap de Funcionalidades

- **Migração Automatizada**: Sugestões de migração alimentadas por IA
- **Compatibilidade de Versão**: Detecção e conversão automática de versão
- **Evolução de Schema**: Evolução de schema compatível com versões anteriores
- **Regras de Validação**: Validação aprimorada com mensagens de erro melhores

## Referências

- [Kubernetes API Versioning](https://kubernetes.io/docs/reference/using-api/api-concepts/#api-versioning)
- [Backstage API Versioning](https://backstage.io/docs/features/software-catalog/system-model)
- [Semantic Versioning](https://semver.org/)
- [Documentação de Schemas TaskTaskRevolution](./schemas/)

