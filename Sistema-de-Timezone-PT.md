# Documentação do Sistema de Timezone

## Visão Geral

O Sistema de Timezone fornece suporte abrangente multi-timezone para projetos globais no TaskTaskRevolution. Ele permite coordenação, agendamento e gerenciamento de projetos em diferentes fusos horários com capacidades avançadas de análise e relatórios.

## Arquitetura

### Componentes Principais

1. **TimezoneManager** - Gerenciamento principal de informações de timezone
2. **TimezoneConverter** - Utilitários de conversão de timezone
3. **GlobalScheduler** - Coordenação de agendamento multi-timezone
4. **TimezoneValidator** - Validação de dados de timezone
5. **TimezonePreferencesManager** - Preferências de timezone do usuário
6. **GlobalReporter** - Análises e relatórios
7. **TimezoneConfig** - Configurações de timezone específicas do projeto
8. **TimezoneMetricsAggregator** - Coleta de métricas de performance

### Modelos de Dados

#### GlobalSchedule
Representa um agendamento com informações de timezone:
- `id`: Identificador único
- `project_name`: Nome do projeto
- `timezone`: Timezone principal
- `start_time`: Hora de início do agendamento
- `end_time`: Hora de fim do agendamento
- `participants`: Lista de participantes

#### GlobalParticipant
Representa um participante em um agendamento global:
- `user_id`: Identificador do usuário
- `timezone`: Timezone do participante
- `name`: Nome do participante
- `is_required`: Se o participante é obrigatório
- `local_start_time`: Hora de início local
- `local_end_time`: Hora de fim local

## Comandos CLI

### Comandos Básicos

```bash
# Definir timezone para contexto atual
ttr timezone set --timezone "America/New_York"

# Converter tempo entre timezones
ttr timezone convert --from "UTC" --to "America/New_York" --time "2024-01-15 14:00:00"

# Listar timezones disponíveis
ttr timezone list

# Mostrar informações de timezone atual
ttr timezone show
```

### Comandos Avançados

```bash
# Sincronizar agendamentos entre timezones
ttr timezone sync --schedule-id "project1"

# Gerar relatórios de timezone
ttr timezone report --format json --output report.json

# Validar configurações de timezone
ttr timezone validate --project "my-project"
```

## Recursos

### 1. Coordenação Multi-Timezone
- Detecção e conversão automática de timezone
- Coordenação de agendamento entre timezones
- Detecção e resolução de conflitos
- Validação de horários de trabalho

### 2. Agendamento Global
- Otimização de agendamento entre timezones
- Nivelamento de recursos com restrições de timezone
- Cálculo de caminho crítico com consciência de timezone
- Estratégias de resolução de conflitos

### 3. Análises e Relatórios
- Métricas de performance entre timezones
- Métricas de colaboração e insights
- Análise de eficiência
- Análise de tendências e avaliação de riscos

### 4. Recursos Avançados
- Gerenciamento de preferências de timezone
- Horários de trabalho customizados por timezone
- Detecção automática de conflitos
- Recomendações de otimização

## Configuração

### Preferências de Timezone
```yaml
timezone_preferences:
  default_timezone: "UTC"
  preferred_timezones: ["UTC", "America/New_York", "Europe/London"]
  working_hours:
    start: "09:00"
    end: "17:00"
    days: ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"]
```

### Configuração de Agendamento Global
```yaml
global_schedule:
  project_name: "Global Project"
  timezone: "UTC"
  start_time: "2024-01-15T09:00:00Z"
  end_time: "2024-01-15T17:00:00Z"
  participants:
    - user_id: "user1"
      timezone: "America/New_York"
      name: "Alice"
      is_required: true
```

## Referência de API

### TimezoneManager
```rust
impl TimezoneManager {
    pub fn new() -> Self
    pub fn get_timezone_info(&self, timezone: &str) -> Result<TimezoneInfo, TimezoneError>
    pub fn list_available_timezones(&self) -> Vec<String>
    pub fn validate_timezone(&self, timezone: &str) -> bool
}
```

### GlobalScheduler
```rust
impl GlobalScheduler {
    pub fn new() -> Self
    pub fn create_schedule(&mut self, project: String, timezone: String, start: DateTime<Utc>, end: DateTime<Utc>) -> Result<String, TimezoneError>
    pub fn add_participant(&mut self, schedule_id: &str, participant: GlobalParticipant) -> Result<(), TimezoneError>
    pub fn coordinate_schedules(&mut self, schedule_ids: Vec<String>) -> CoordinationResult
    pub fn detect_schedule_conflict(&self, schedule1: &str, schedule2: &str) -> Option<ScheduleConflict>
    pub fn optimize_schedule(&self, schedule: &GlobalSchedule) -> OptimizedSchedule
}
```

### GlobalReporter
```rust
impl GlobalReporter {
    pub fn new() -> Self
    pub fn generate_global_report(&self, schedules: &[GlobalSchedule]) -> GlobalReport
    pub fn export_report(&self, format: ReportFormat) -> Result<String, TimezoneError>
    pub fn calculate_performance_metrics(&self, schedules: &[GlobalSchedule]) -> PerformanceMetrics
    pub fn calculate_collaboration_metrics(&self, schedules: &[GlobalSchedule]) -> CollaborationMetrics
}
```

## Exemplos

### Uso Básico
```rust
use task_task_revolution::domain::timezone::*;

// Criar um gerenciador de timezone
let mut manager = TimezoneManager::new();

// Obter informações de timezone
let info = manager.get_timezone_info("America/New_York")?;

// Criar um agendador global
let mut scheduler = GlobalScheduler::new();

// Criar um agendamento
let schedule_id = scheduler.create_schedule(
    "Global Project".to_string(),
    "UTC".to_string(),
    Utc::now(),
    Utc::now() + Duration::hours(8)
)?;

// Adicionar participantes
let participant = GlobalParticipant {
    user_id: "user1".to_string(),
    timezone: "America/New_York".to_string(),
    name: "Alice".to_string(),
    is_required: true,
    local_start_time: Utc::now(),
    local_end_time: Utc::now() + Duration::hours(8),
};

scheduler.add_participant(&schedule_id, participant)?;
```

### Análises Avançadas
```rust
// Gerar relatórios abrangentes
let reporter = GlobalReporter::new();
let report = reporter.generate_global_report(&schedules);

// Exportar em diferentes formatos
let json_report = reporter.export_report(ReportFormat::Json)?;
let csv_report = reporter.export_report(ReportFormat::Csv)?;
```

## Tratamento de Erros

O sistema de timezone fornece tratamento abrangente de erros:

```rust
#[derive(Debug, Clone, PartialEq, Serialize, Deserialize)]
pub enum TimezoneError {
    InvalidTimezone(String),
    ScheduleNotFound(String),
    ParticipantNotFound(String),
    ConflictDetected(ScheduleConflict),
    ValidationFailed(String),
    ConversionError(String),
}
```

## Considerações de Performance

- Conversões de timezone são armazenadas em cache para performance
- Coordenação de grandes agendamentos usa algoritmos otimizados
- Agregação de métricas é feita incrementalmente
- Uso de memória é otimizado para grandes conjuntos de dados

## Testes

O sistema de timezone inclui testes abrangentes:
- Testes unitários para todos os componentes
- Testes de integração para fluxos de trabalho end-to-end
- Testes de performance para grandes conjuntos de dados
- Testes de tratamento de erros

Executar testes com:
```bash
cargo test --lib timezone
cargo test --lib global_scheduler
cargo test --lib global_reporter
```

## Melhorias Futuras

- Atualizações de timezone em tempo real
- Estratégias avançadas de resolução de conflitos
- Otimização baseada em machine learning
- Integração com sistemas de calendário externos
- Suporte a aplicativo móvel para gerenciamento de timezone

