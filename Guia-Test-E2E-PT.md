# Guia do Comando Test E2E

O comando `ttr test-e2e` fornece utilitários de teste end-to-end (E2E) para validar a saída HTML gerada pelo sistema de build do TaskTaskRevolution. Este comando ajuda desenvolvedores e engenheiros de QA a testar a geração de sites estáticos, validar estrutura HTML e gerar relatórios de teste abrangentes.

## Visão Geral

O sistema de testes E2E fornece:
- **Validação HTML** - Validar arquivos HTML gerados
- **Execução de testes** - Executar testes E2E baseados em navegador
- **Criação de testes** - Gerar templates de teste
- **Relatórios** - Gerar relatórios de teste detalhados com screenshots e vídeos

## Sintaxe do Comando

```bash
ttr test-e2e <subcomando> [opções]
```

## Subcomandos Disponíveis

### Executar Testes

Executar testes E2E contra o site HTML gerado.

```bash
ttr test-e2e run [opções]
```

**Opções:**

| Opção | Descrição | Padrão |
|-------|-----------|--------|
| `-s, --suite <suite>` | Suite de testes (all, smoke, regression, integration) | `all` |
| `-b, --browser <navegador>` | Navegador (chrome, firefox, safari, edge) | `chrome` |
| `--headless` | Executar em modo headless | `false` |
| `--parallel` | Executar testes em paralelo | `false` |
| `--base-url <url>` | URL base para testes | `http://localhost:3000` |
| `--timeout <segundos>` | Timeout do teste em segundos | `30` |
| `--screenshot-on-failure` | Capturar screenshots em falhas | `false` |
| `--video-recording` | Gravar vídeo da execução do teste | `false` |
| `-o, --output <dir>` | Diretório de saída para resultados | `./test-results` |
| `--test-type <tipo>` | Filtrar por tipo de teste | - |
| `--viewport-width <largura>` | Largura do viewport | `1920` |
| `--viewport-height <altura>` | Altura do viewport | `1080` |

**Exemplos:**

```bash
# Executar todos os testes
ttr test-e2e run

# Executar apenas testes smoke
ttr test-e2e run --suite smoke

# Executar em modo headless com Chrome
ttr test-e2e run --browser chrome --headless

# Executar com screenshots em falhas
ttr test-e2e run --screenshot-on-failure --output ./results

# Executar com gravação de vídeo
ttr test-e2e run --video-recording --parallel

# Executar tipo de teste específico
ttr test-e2e run --test-type regression
```

### Gerar Relatório

Gerar um relatório de teste a partir de resultados anteriores.

```bash
ttr test-e2e report [opções]
```

**Opções:**

| Opção | Descrição | Padrão |
|-------|-----------|--------|
| `-i, --input <dir>` | Diretório de entrada com resultados de teste | `./test-results` |
| `-o, --output <arquivo>` | Arquivo de saída para relatório | `./e2e-report.html` |
| `--format <formato>` | Formato do relatório (html, json, csv) | `html` |

**Exemplos:**

```bash
# Gerar relatório HTML
ttr test-e2e report --input ./test-results --output report.html

# Gerar relatório JSON
ttr test-e2e report --format json --output report.json

# Gerar relatório CSV
ttr test-e2e report --format csv --output report.csv
```

### Validar HTML

Validar arquivos HTML para estrutura e conformidade.

```bash
ttr test-e2e validate [opções]
```

**Opções:**

| Opção | Descrição | Padrão |
|-------|-----------|--------|
| `-i, --input <caminho>` | Arquivo HTML ou diretório | - |
| `-o, --output <arquivo>` | Arquivo de saída para resultados | `./validation-results.json` |
| `--rules <regras>` | Regras de validação a aplicar | - |
| `--strict` | Falhar em avisos | `false` |

**Exemplos:**

```bash
# Validar um único arquivo HTML
ttr test-e2e validate --input dist/index.html

# Validar todos os arquivos HTML no diretório
ttr test-e2e validate --input dist/

# Validar com modo estrito
ttr test-e2e validate --input dist/ --strict

# Validar com regras personalizadas
ttr test-e2e validate --input dist/ --rules accessibility,seo
```

### Criar Template de Teste

Criar um novo template de teste E2E.

```bash
ttr test-e2e create [opções]
```

**Opções:**

| Opção | Descrição | Padrão |
|-------|-----------|--------|
| `-n, --name <nome>` | Nome do teste | - |
| `-d, --description <desc>` | Descrição do teste | - |
| `--test-type <tipo>` | Tipo de teste (smoke, regression, integration, performance, accessibility, responsive) | `smoke` |
| `-o, --output <arquivo>` | Arquivo de saída | `./test.yaml` |

**Exemplos:**

```bash
# Criar um teste smoke
ttr test-e2e create \
  --name "homepage_loads" \
  --description "Verify homepage loads correctly" \
  --test-type smoke

# Criar um teste de regressão
ttr test-e2e create \
  --name "project_list_display" \
  --description "Verify project list displays correctly" \
  --test-type regression \
  --output ./tests/regression/project-list.yaml
```

## Tipos de Teste

### Testes Smoke

Testes rápidos para verificar funcionalidade básica:

```bash
ttr test-e2e run --suite smoke --headless
```

**Exemplos:**
- Homepage carrega
- Navegação funciona
- Links básicos são clicáveis

### Testes de Regressão

Testes para prevenir regressões:

```bash
ttr test-e2e run --suite regression
```

**Exemplos:**
- Integridade de dados entre páginas
- Submissões de formulários
- Consistência de exibição de dados

### Testes de Integração

Testes para funcionalidades integradas:

```bash
ttr test-e2e run --suite integration
```

**Exemplos:**
- Workflows multi-página
- Persistência de dados
- Navegação entre páginas

### Testes de Performance

Testes para performance:

```bash
ttr test-e2e run --test-type performance
```

**Exemplos:**
- Tempos de carregamento de página
- Carregamento de recursos
- Performance de renderização

### Testes de Acessibilidade

Testes para acessibilidade:

```bash
ttr test-e2e run --test-type accessibility
```

**Exemplos:**
- Labels ARIA
- Navegação por teclado
- Compatibilidade com leitor de tela

### Testes Responsivos

Testes para design responsivo:

```bash
ttr test-e2e run --test-type responsive
```

**Exemplos:**
- Renderização de viewport mobile
- Renderização de viewport tablet
- Comportamento de breakpoints

## Configuração de Testes

### Configuração de Navegador

Navegadores suportados:
- **Chrome** (padrão)
- **Firefox**
- **Safari**
- **Edge**

```bash
# Executar testes em múltiplos navegadores
ttr test-e2e run --browser chrome --headless
ttr test-e2e run --browser firefox --headless
ttr test-e2e run --browser edge --headless
```

### Configuração de Viewport

Viewport padrão: 1920x1080

```bash
# Viewport mobile
ttr test-e2e run --viewport-width 375 --viewport-height 667

# Viewport tablet
ttr test-e2e run --viewport-width 768 --viewport-height 1024

# Viewport desktop
ttr test-e2e run --viewport-width 1920 --viewport-height 1080
```

### Configuração de Timeout

Timeout padrão: 30 segundos

```bash
# Timeout curto para testes rápidos
ttr test-e2e run --timeout 10

# Timeout longo para testes lentos
ttr test-e2e run --timeout 60
```

## Fluxo de Execução de Testes

### 1. Construir o Site

```bash
# Construir o site estático
ttr build --output dist
```

### 2. Servir o Site

```bash
# Servir o site (em outro terminal)
ttr serve --directory dist --port 3000
```

### 3. Executar Testes

```bash
# Executar testes E2E
ttr test-e2e run \
  --base-url http://localhost:3000 \
  --screenshot-on-failure \
  --output ./test-results
```

### 4. Gerar Relatório

```bash
# Gerar relatório HTML
ttr test-e2e report \
  --input ./test-results \
  --output ./e2e-report.html
```

## Estrutura do Relatório de Testes

### Relatório HTML

O relatório HTML inclui:
- **Resumo** - Total de testes, aprovados, falhados, ignorados
- **Resultados de Testes** - Resultados detalhados para cada teste
- **Screenshots** - Screenshots em falhas (se habilitado)
- **Vídeos** - Vídeos de execução de teste (se habilitado)
- **Timing** - Duração de cada teste

### Relatório JSON

Saída JSON estruturada:

```json
{
  "summary": {
    "total_tests": 10,
    "passed_tests": 8,
    "failed_tests": 1,
    "skipped_tests": 1,
    "success_rate": 80.0,
    "total_duration": "45.23s"
  },
  "results": [
    {
      "test_name": "homepage_loads",
      "status": "Passed",
      "duration": "2.34s",
      "error_message": null
    }
  ]
}
```

## Casos de Uso

### Integração CI/CD

```yaml
# .github/workflows/e2e-tests.yml
name: E2E Tests

on: [push, pull_request]

jobs:
  e2e-tests:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions-rs/toolchain@v1
        with:
          toolchain: stable
      - name: Install TTR
        run: cargo install --path .
      - name: Build Site
        run: ttr build --output dist
      - name: Run E2E Tests
        run: |
          ttr test-e2e run \
            --suite smoke \
            --headless \
            --screenshot-on-failure \
            --output ./test-results
      - name: Generate Report
        run: |
          ttr test-e2e report \
            --input ./test-results \
            --output ./e2e-report.html
      - name: Upload Report
        uses: actions/upload-artifact@v3
        with:
          name: e2e-report
          path: ./e2e-report.html
```

### Validação Pré-Implantação

```bash
#!/bin/bash
# pre-deployment-e2e.sh

echo "Building site..."
ttr build --output dist

echo "Starting server..."
ttr serve --directory dist --port 3000 &
SERVER_PID=$!

sleep 5  # Wait for server to start

echo "Running E2E tests..."
ttr test-e2e run \
  --suite all \
  --headless \
  --screenshot-on-failure \
  --video-recording \
  --output ./test-results

TEST_EXIT_CODE=$?

echo "Generating report..."
ttr test-e2e report \
  --input ./test-results \
  --output ./e2e-report.html

# Kill server
kill $SERVER_PID

exit $TEST_EXIT_CODE
```

### Fluxo de Validação HTML

```bash
# Validar todos os HTML gerados
ttr test-e2e validate \
  --input dist/ \
  --strict \
  --output validation-results.json

# Verificar resultados
if [ $? -ne 0 ]; then
  echo "❌ HTML validation failed"
  cat validation-results.json | jq '.'
  exit 1
fi

echo "✅ All HTML files valid"
```

## Melhores Práticas

1. **Execute testes smoke frequentemente** - Validação rápida após builds
2. **Use modo headless em CI/CD** - Execução mais rápida
3. **Habilite screenshots em falhas** - Melhor debugging
4. **Teste em múltiplos navegadores** - Compatibilidade cross-browser
5. **Teste diferentes viewports** - Validação de design responsivo
6. **Valide HTML antes de testar** - Capture problemas cedo
7. **Salve histórico de testes** - Acompanhe resultados ao longo do tempo

## Troubleshooting

### Testes Falham ao Iniciar

Se os testes falharem ao iniciar:

1. Verifique se o servidor está rodando:
   ```bash
   curl http://localhost:3000
   ```

2. Verifique a URL base:
   ```bash
   ttr test-e2e run --base-url http://localhost:3000 --verbose
   ```

3. Verifique disponibilidade do navegador:
   ```bash
   # Verificar se Chrome está instalado
   which google-chrome || which chromium-browser
   ```

### Testes Timeout

Se os testes derem timeout:

1. Aumente o timeout:
   ```bash
   ttr test-e2e run --timeout 60
   ```

2. Verifique performance do servidor
3. Execute testes sequencialmente (desabilite paralelo):
   ```bash
   ttr test-e2e run --parallel false
   ```

### Screenshots Não Gerados

Se screenshots não forem gerados:

1. Habilite flag de screenshot:
   ```bash
   ttr test-e2e run --screenshot-on-failure
   ```

2. Verifique permissões do diretório de saída
3. Verifique espaço em disco

## Documentação Relacionada

- [Guia de Testes](./testing-guide.md) - Informações gerais de testes
- [Comando Build](Referencia-CLI-PT#build) - Construir site estático
- [Comando Serve](Referencia-CLI-PT#serve) - Servir arquivos HTML
- [Guia Test Data](./guia-test-data.md) - Validação de dados

---

**Versão:** v0.7.0  
**Última Atualização:** 2025-01-31  
**Público-Alvo:** Desenvolvedores, Engenheiros de QA, DevOps

