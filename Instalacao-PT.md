# Guia de Instalação

Este guia ajudará você a instalar o TaskTaskRevolution em seu sistema.

## Pré-requisitos

- **Rust**: Versão 1.70 ou superior
- **Cargo**: Vem com a instalação do Rust
- **Git**: Para clonar o repositório (opcional, se instalando a partir do código-fonte)
- **Requisitos do Sistema**: 
  - Linux, macOS ou Windows
  - Pelo menos 100 MB de espaço livre em disco

## Métodos de Instalação

### Método 1: Instalar a partir do Código-Fonte (Recomendado)

Este é o método recomendado para obter os recursos mais recentes e correções de bugs.

#### Passo 1: Clonar o Repositório

```bash
git clone https://github.com/flaviogranato/tasktaskrevolution.git
cd tasktaskrevolution
```

#### Passo 2: Compilar o Projeto

```bash
# Compilar em modo release (recomendado para produção)
cargo build --release

# O binário estará em: target/release/ttr
```

#### Passo 3: Instalar o Binário

```bash
# Instalar globalmente usando Cargo
cargo install --path .

# Ou copiar manualmente o binário para seu PATH
# Linux/macOS:
sudo cp target/release/ttr /usr/local/bin/

# Windows: Adicionar ao PATH manualmente
```

#### Passo 4: Verificar Instalação

```bash
ttr --version
# Deve exibir: ttr 0.7.0
```

### Método 2: Instalar via Cargo (do crates.io)

Se o projeto estiver publicado no crates.io:

```bash
cargo install task-task-revolution
```

### Método 3: Baixar Binários Pré-compilados

Binários pré-compilados podem estar disponíveis na página de [Releases](https://github.com/flaviogranato/tasktaskrevolution/releases).

1. Baixe o binário apropriado para sua plataforma
2. Extraia e adicione ao seu PATH
3. Verifique a instalação com `ttr --version`

## Instruções Específicas por Plataforma

### Linux

#### Usando Gerenciador de Pacotes (se disponível)

Algumas distribuições podem fornecer pacotes. Verifique o repositório de pacotes da sua distribuição.

#### Instalação Manual

```bash
# Compilar a partir do código-fonte
git clone https://github.com/flaviogranato/tasktaskrevolution.git
cd tasktaskrevolution
cargo build --release
sudo cp target/release/ttr /usr/local/bin/
```

### macOS

#### Usando Homebrew (se disponível)

```bash
brew install task-task-revolution
```

#### Instalação Manual

```bash
# Compilar a partir do código-fonte
git clone https://github.com/flaviogranato/tasktaskrevolution.git
cd tasktaskrevolution
cargo build --release
sudo cp target/release/ttr /usr/local/bin/
```

### Windows

#### Usando Chocolatey (se disponível)

```choco
choco install task-task-revolution
```

#### Instalação Manual

1. Instale Rust de [rustup.rs](https://rustup.rs/)
2. Abra PowerShell ou Prompt de Comando
3. Clone e compile:
   ```powershell
   git clone https://github.com/flaviogranato/tasktaskrevolution.git
   cd tasktaskrevolution
   cargo build --release
   ```
4. Adicione `target\release\` à variável de ambiente PATH
5. Reinicie seu terminal

## Pós-Instalação

### Inicializar seu Workspace

Após a instalação, inicialize seu workspace:

```bash
ttr init --name "Seu Nome" --email "seu@email.com" --company "Sua Empresa"
```

### Verificar Completions de Shell

Gere completions de shell para melhor experiência CLI:

```bash
# Para bash
ttr completions --shell bash --install

# Para zsh
ttr completions --shell zsh --install

# Para fish
ttr completions --shell fish --install

# Para PowerShell
ttr completions --shell powershell --install
```

## Troubleshooting

### Problema: Comando não encontrado

**Solução**: Certifique-se de que o binário está no seu PATH:
- Linux/macOS: Verifique `/usr/local/bin/` ou `~/.cargo/bin/`
- Windows: Verifique variáveis de ambiente

### Problema: Permissão negada

**Solução**: Use `sudo` para instalação em todo o sistema ou instale em `~/.cargo/bin/`

### Problema: Versão do Rust muito antiga

**Solução**: Atualize o Rust:
```bash
rustup update
```

### Problema: Compilação falha

**Solução**: 
1. Certifique-se de ter a toolchain Rust mais recente: `rustup update`
2. Verifique dependências do sistema (compilador C, etc.)
3. Revise mensagens de erro para requisitos específicos

## Próximos Passos

- Veja o [Guia de Início Rápido](./quick-start.md) para seus primeiros passos
- Leia o [Guia de Configuração](./configuration.md) para opções de configuração
- Consulte a [Referência CLI](#cli-reference.md) para todos os comandos disponíveis

## Desinstalação

### Remover Binário

```bash
# Se instalado via cargo install
cargo uninstall task-task-revolution

# Se instalado manualmente
sudo rm /usr/local/bin/ttr  # Linux/macOS
# Windows: Remover do PATH manualmente
```

### Remover Dados do Workspace

Seus dados de workspace são armazenados no diretório do projeto. Simplesmente remova o workspace se quiser limpar:

```bash
# Remover configuração do workspace
rm -rf .ttr/
rm config.yaml
```

---

**Versão:** v0.7.0  
**Última Atualização:** 2025-01-31

