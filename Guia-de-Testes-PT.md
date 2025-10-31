# Guia de Testes para TTR

Este documento fornece um guia abrangente sobre a infraestrutura de testes e suites de testes disponíveis no projeto TTR.

## Visão Geral

O projeto TTR inclui uma infraestrutura abrangente de testes com múltiplas suites de testes projetadas para garantir qualidade de código, performance, segurança e compatibilidade.

## Suites de Testes

### 1. Testes Unitários
- **Propósito**: Testar componentes e funções individuais em isolamento
- **Localização**: Diretório `src/` com módulos `#[cfg(test)]`
- **Cobertura**: Camadas Domain, Application, Infrastructure e Interface
- **Execução**: `cargo test --lib`

### 2. Testes de Integração
- **Propósito**: Testar a interação entre diferentes componentes
- **Localização**: Diretório `tests/`
- **Categorias**:
  - Testes de integração CLI
  - Testes de adaptadores
  - Testes de performance
  - Testes de compatibilidade
  - Testes E2E
  - Testes de segurança
  - Testes de regressão

### 3. Testes de Performance
- **Propósito**: Medir e validar performance do sistema
- **Configuração**: Timeouts, limites de memória e tamanhos de dados configuráveis
- **Tipos de Teste**:
  - Performance de comandos CLI
  - Performance de build
  - Performance de operações de repositório
  - Performance de geração HTML

### 4. Testes de Stress
- **Propósito**: Testar comportamento do sistema sob condições extremas
- **Cenários**:
  - Comandos CLI concorrentes
  - Operações com grandes conjuntos de dados
  - Operações intensivas de memória
  - Operações intensivas de CPU
  - Stress no sistema de arquivos

### 5. Testes de Regressão
- **Propósito**: Garantir que funcionalidades existentes continuam funcionando após mudanças
- **Categorias**:
  - Regressão de comandos CLI
  - Regressão de validação de dados
  - Regressão de geração HTML
  - Regressão de parsing YAML

### 6. Testes de Segurança
- **Propósito**: Identificar vulnerabilidades e problemas de segurança
- **Categorias**:
  - Segurança de validação de entrada
  - Segurança do sistema de arquivos
  - Segurança de proteção de dados
  - Segurança de injeção de comandos
  - Segurança XSS

### 7. Testes de Compatibilidade
- **Propósito**: Garantir compatibilidade entre diferentes versões e plataformas
- **Categorias**:
  - Compatibilidade de migração de dados
  - Compatibilidade de formato de arquivo
  - Compatibilidade de interface CLI
  - Compatibilidade de API

### 8. Testes E2E
- **Propósito**: Testar fluxos de trabalho completos do usuário do início ao fim
- **Cenários**:
  - Fluxo de trabalho completo
  - Gerenciamento de empresas
  - Gerenciamento de projetos
  - Gerenciamento de recursos
  - Gerenciamento de tarefas
  - Geração HTML

## Configuração de Testes

A configuração de testes é gerenciada através de `tests/test_config.yaml` e inclui:

- Configurações globais de testes
- Configurações específicas de suites
- Configurações de integração CI/CD
- Gerenciamento de dados de teste
- Configuração de relatórios

## Executando Testes

### Desenvolvimento Local

```bash
# Executar todos os testes
cargo test

# Executar suite de testes específica
cargo test --test cli
cargo test --test performance
cargo test --test security

# Executar com saída verbosa
cargo test --verbose

# Executar com features específicas
cargo test --features test-suite
```

### Pipeline CI/CD

O projeto inclui múltiplos workflows CI/CD:

1. **CI Básico** (`.github/workflows/ci.yml`)
   - Build e teste básicos
   - Verificação de formato
   - Linting Clippy

2. **CI Abrangente** (`.github/workflows/comprehensive-ci.yml`)
   - Suite de testes estendida
   - Testes de performance
   - Varredura de segurança
   - Análise de cobertura

3. **CI Avançado** (`.github/workflows/advanced-ci.yml`)
   - Suite completa de testes
   - Testes de stress
   - Testes de fuzz
   - Testes de benchmark

4. **Pipeline QA** (`.github/workflows/qa.yml`)
   - Garantia de qualidade
   - Testes de navegação
   - Testes de performance
   - Varreduras de segurança

## Gerenciamento de Dados de Teste

### Geração de Dados de Teste
- Geração automática de dados de teste baseada em configuração
- Tamanhos de dados configuráveis (small, medium, large, xlarge)
- Limpeza após execução de testes

### Categorias de Dados de Teste
- **Small**: < 100 entidades
- **Medium**: 100-1000 entidades
- **Large**: 1000-10000 entidades
- **XLarge**: > 10000 entidades

## Testes de Performance

### Métricas Rastreadas
- Tempo de execução
- Uso de memória
- Uso de CPU
- Throughput
- Tempo de resposta

### Limites de Performance
- Tempo máximo de execução: 30 segundos
- Limite de memória: 512 MB
- Limite de uso de CPU: 80%

## Testes de Segurança

### Categorias de Segurança
- Validação de entrada
- Segurança do sistema de arquivos
- Proteção de dados
- Autenticação
- Autorização
- Ataques de injeção
- Path traversal
- Injeção de comandos
- XSS
- CSRF

### Ferramentas de Segurança
- Cargo audit para varredura de vulnerabilidades
- Semgrep para análise estática
- Suites de testes de segurança customizadas

## Testes de Compatibilidade

### Plataformas Testadas
- Linux (Ubuntu, CentOS, Debian)
- Windows (10, 11, Server)
- macOS (10.15+, 11+, 12+)

### Versões Rust Testadas
- Rust 1.90
- Stable
- Beta
- Nightly

### Compatibilidade de Formato de Dados
- YAML
- JSON
- CSV
- HTML
- XML

## Relatórios de Teste

### Formatos de Relatório
- Relatórios HTML
- Relatórios JSON
- Relatórios XML
- Relatórios JUnit

### Relatórios de Cobertura
- Cobertura de linha
- Cobertura de branch
- Cobertura de função
- Cobertura de região

### Relatórios de Performance
- Análise de tempo de execução
- Análise de uso de memória
- Análise de uso de CPU
- Análise de throughput

## Melhores Práticas

### Escrever Testes
1. **Nomenclatura de Testes**: Use nomes descritivos que expliquem o que está sendo testado
2. **Estrutura de Testes**: Siga o padrão Arrange-Act-Assert
3. **Isolamento de Testes**: Cada teste deve ser independente
4. **Dados de Teste**: Use dados de teste realistas
5. **Teste de Erros**: Teste tanto cenários de sucesso quanto de falha

### Manutenção de Testes
1. **Atualizações Regulares**: Mantenha testes atualizados com mudanças de código
2. **Revisão de Testes**: Revise testes durante revisão de código
3. **Documentação de Testes**: Documente cenários de teste complexos
4. **Performance de Testes**: Monitore tempo de execução de testes

### Integração CI/CD
1. **Feedback Rápido**: Mantenha tempo de execução de testes razoável
2. **Execução Paralela**: Use execução paralela sempre que possível
3. **Categorização de Testes**: Categorize testes por importância
4. **Tratamento de Falhas**: Implemente tratamento e relatório adequados de falhas

## Troubleshooting

### Problemas Comuns

#### Falhas de Testes
- Verifique dados e configuração de testes
- Verifique ambiente de teste
- Revise logs e saída de testes
- Verifique condições de corrida

#### Problemas de Performance
- Monitore uso de recursos
- Verifique vazamentos de memória
- Otimize tamanho de dados de teste
- Use timeouts apropriados

#### Problemas de Segurança
- Revise resultados de testes de segurança
- Verifique falsos positivos
- Atualize padrões de testes de segurança
- Monitore novas vulnerabilidades

### Depuração de Testes

```bash
# Executar testes com saída de debug
RUST_LOG=debug cargo test

# Executar teste específico com saída
cargo test test_name -- --nocapture

# Executar testes com backtrace
RUST_BACKTRACE=1 cargo test
```

## Contribuindo

### Adicionar Novos Testes
1. Siga padrões de testes existentes
2. Adicione configuração de teste apropriada
3. Atualize documentação de testes
4. Certifique-se de que testes são mantíveis

### Processo de Revisão de Testes
1. Revise cobertura de testes
2. Verifique qualidade de testes
3. Verifique performance de testes
4. Certifique-se de documentação de testes

## Recursos

- [Documentação de Testes Rust](https://doc.rust-lang.org/book/ch11-00-testing.html)
- [Documentação de Cargo Test](https://doc.rust-lang.org/cargo/commands/cargo-test.html)
- [Documentação de GitHub Actions](https://docs.github.com/en/actions)
- [Documentação de Cargo Tarpaulin](https://github.com/xd009642/tarpaulin)

