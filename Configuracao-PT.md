# Guia de Configuração

Aprenda como configurar o TaskTaskRevolution para suas necessidades.

## Arquivo de Configuração

O arquivo de configuração principal é `config.yaml` na raiz do seu workspace. Ele é criado automaticamente quando você executa `ttr init`.

## Configuração Básica

### Configuração Inicial

```bash
ttr init \
  --name "Seu Nome" \
  --email "seu@email.com" \
  --company "Sua Empresa" \
  --timezone "UTC" \
  --work-hours-start "09:00" \
  --work-hours-end "18:00" \
  --work-days "monday,tuesday,wednesday,thursday,friday"
```

### Estrutura do Arquivo de Configuração

O `config.yaml` gerado se parece com:

```yaml
apiVersion: tasktaskrevolution.io/v1alpha1
kind: Config
metadata:
  createdBy: "seu@email.com"
  createdAt: "2025-01-31T12:00:00Z"
spec:
  manager:
    name: "Seu Nome"
    email: "seu@email.com"
  company:
    name: "Sua Empresa"
  timezone: "UTC"
  workHours:
    start: "09:00"
    end: "18:00"
  workDays:
    - "monday"
    - "tuesday"
    - "wednesday"
    - "thursday"
    - "friday"
```

## Configuração Avançada

### Configurações de Timezone

```yaml
spec:
  timezone: "America/New_York"  # Use nomes de timezone IANA
```

Timezones comuns:
- `UTC` - Tempo Universal Coordenado
- `America/New_York` - Horário do Leste
- `America/Los_Angeles` - Horário do Pacífico
- `Europe/London` - Horário de Greenwich
- `Europe/Paris` - Horário da Europa Central
- `Asia/Tokyo` - Horário Padrão do Japão

### Horas de Trabalho

```yaml
spec:
  workHours:
    start: "08:00"    # Formato 24 horas (HH:MM)
    end: "17:00"      # Formato 24 horas (HH:MM)
```

### Dias de Trabalho

```yaml
spec:
  workDays:
    - "monday"
    - "tuesday"
    - "wednesday"
    - "thursday"
    - "friday"
    # Opções: monday, tuesday, wednesday, thursday, friday, saturday, sunday
```

### Configuração Multi-Empresa

Se você gerencia múltiplas empresas, cada empresa pode ter sua própria configuração em `companies/<CODE>/company.yaml`.

## Variáveis de Ambiente

Algumas configurações podem ser sobrescritas via variáveis de ambiente:

```bash
export TTR_TIMEZONE="America/New_York"
export TTR_WORK_HOURS_START="09:00"
export TTR_WORK_HOURS_END="18:00"
```

## Configuração CLI

### Valores Padrão

Você pode definir valores padrão para parâmetros comuns:

```bash
# Definir empresa padrão
export TTR_DEFAULT_COMPANY="TECH-001"

# Definir timezone padrão
export TTR_TIMEZONE="UTC"
```

### Saída Verbosa

Habilitar saída verbosa/debug:

```bash
ttr --verbose <comando>
# ou
ttr --debug <comando>
```

### Saída JSON

Solicitar saída JSON para comandos:

```bash
ttr list projects --format json
ttr query --query "status=active" --format json
```

## Validação

Validar sua configuração:

```bash
# Validar sistema inteiro
ttr validate system

# Validar configuração específica
ttr validate config
```

## Melhores Práticas de Configuração

1. **Use Nomes Descritivos**: Escolha nomes claros para empresas e projetos
2. **Timezones Consistentes**: Use configurações de timezone consistentes em projetos relacionados
3. **Horas de Trabalho**: Defina horas de trabalho realistas que correspondam ao horário da sua equipe
4. **Controle de Versão**: Faça commit de `config.yaml` no controle de versão (sem dados sensíveis)
5. **Backup**: Faça backup regularmente dos seus arquivos de configuração

## Troubleshooting

### Problema: Configuração não encontrada

**Solução**: Certifique-se de estar em um diretório workspace com `config.yaml`:
```bash
# Verificar se config existe
ls config.yaml

# Inicializar se faltar
ttr init
```

### Problema: Timezone inválido

**Solução**: Use nomes de timezone IANA válidos:
```bash
# Listar timezones válidos
ttr timezone list

# Definir timezone válido
ttr init --timezone "America/New_York"
```

### Problema: Horas de trabalho não respeitadas

**Solução**: Verifique se timezone e horas de trabalho estão definidos corretamente:
```bash
ttr validate system
```

## Próximos Passos

- Leia os [Guias do Usuário](#) para configuração específica de funcionalidades
- Consulte a [Documentação de Schemas](Home-EN) para referência completa do schema
- Veja o [Guia de Migração](#migration-guide.md) para mudanças de configuração

---

**Versão:** v0.7.0  
**Última Atualização:** 2025-01-31

