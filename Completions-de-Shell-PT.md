# Completions de Shell do TTR

Este documento descreve o sistema de completions de shell para TTR, que fornece completamento inteligente de comandos e argumentos para vários shells.

## Visão Geral

O TTR inclui um sistema abrangente de completions de shell que suporta múltiplos shells e fornece completamento inteligente para:

- Comandos e subcomandos
- Argumentos e opções de comandos
- Caminhos de arquivos e códigos de entidades
- Valores dinâmicos (códigos de empresa, códigos de projeto, etc.)

## Shells Suportados

- **Bash** - Linux, macOS, WSL
- **Zsh** - Linux, macOS, WSL
- **Fish** - Linux, macOS, WSL
- **PowerShell** - Windows, Linux, macOS
- **Elvish** - Linux, macOS, WSL

## Instalação

### Instalação Automática

Use os scripts de instalação fornecidos:

**Linux/macOS:**
```bash
# Instalar para shell atual
./scripts/install-completions.sh

# Instalar para shell específico
./scripts/install-completions.sh --shell bash

# Instalar para todos os shells
./scripts/install-completions.sh --all
```

**Windows:**
```powershell
# Instalar para PowerShell
.\scripts\install-completions.ps1 -Shell powershell

# Instalar para todos os shells
.\scripts\install-completions.ps1 -All
```

### Instalação Manual

#### Bash

1. Gerar completions:
```bash
ttr completions bash > ttr.bash
```

2. Instalar em todo o sistema:
```bash
sudo cp ttr.bash /usr/share/bash-completion/completions/ttr
```

3. Ou instalar para usuário:
```bash
mkdir -p ~/.local/share/bash-completion/completions
cp ttr.bash ~/.local/share/bash-completion/completions/ttr
```

4. Adicionar ao seu `~/.bashrc`:
```bash
export BASH_COMPLETION_USER_FILE="$HOME/.local/share/bash-completion/completions/ttr"
```

#### Zsh

1. Gerar completions:
```bash
ttr completions zsh > _ttr
```

2. Instalar em todo o sistema:
```bash
sudo cp _ttr /usr/local/share/zsh/site-functions/_ttr
```

3. Ou instalar para usuário:
```bash
mkdir -p ~/.zsh/completions
cp _ttr ~/.zsh/completions/_ttr
```

4. Adicionar ao seu `~/.zshrc`:
```zsh
fpath=(~/.zsh/completions $fpath)
autoload -U compinit && compinit
```

#### Fish

1. Gerar completions:
```bash
ttr completions fish > ttr.fish
```

2. Instalar:
```bash
mkdir -p ~/.config/fish/completions
cp ttr.fish ~/.config/fish/completions/ttr.fish
```

#### PowerShell

1. Gerar completions:
```powershell
ttr completions powershell > ttr.ps1
```

2. Instalar:
```powershell
$completionDir = "$env:USERPROFILE\Documents\WindowsPowerShell\Modules\TTR\Completions"
New-Item -ItemType Directory -Force -Path $completionDir
Copy-Item ttr.ps1 $completionDir\ttr.ps1
```

3. Adicionar ao seu perfil PowerShell:
```powershell
Import-Module "$env:USERPROFILE\Documents\WindowsPowerShell\Modules\TTR\Completions\ttr.ps1" -Force
```

#### Elvish

1. Gerar completions:
```bash
ttr completions elvish > ttr.elv
```

2. Instalar:
```bash
mkdir -p ~/.elvish/lib
cp ttr.elv ~/.elvish/lib/ttr.elv
```

## Uso

Após a instalação, reinicie seu shell e use completamento por tab:

```bash
# Completar comandos
ttr <TAB>
ttr create <TAB>
ttr list <TAB>

# Completar argumentos
ttr create company --name <TAB>
ttr create project --company <TAB>

# Completar caminhos de arquivos
ttr build --output <TAB>
```

## Recursos

### Completamento de Comandos

- Todos os comandos e subcomandos TTR
- Aliases de comandos (ex: `c` para `create`, `l` para `list`)
- Opções globais (`--verbose`, `--debug`, `--quiet`)

### Completamento de Argumentos

- Argumentos obrigatórios e opcionais
- Tipos de argumentos (strings, números, booleanos)
- Caminhos de arquivos e diretórios
- Códigos de entidades (códigos de empresa, códigos de projeto, códigos de recursos)

### Completamento Dinâmico

- Códigos de empresa de empresas existentes
- Códigos de projeto de projetos existentes
- Códigos de recursos de recursos existentes
- Códigos de tarefas de tarefas existentes

### Completamento Contextual

- Diferentes completamentos baseados no comando atual
- Completamentos específicos de subcomandos
- Completamentos específicos de opções

## Configuração

### Personalização

Você pode personalizar o comportamento de completamento modificando os scripts de completamento ou usando configuração específica do shell.

### Troubleshooting

#### Completamentos Não Funcionando

1. **Verificar Instalação**: Verifique se os arquivos de completamento estão no local correto
2. **Reiniciar Shell**: Reinicie seu shell após a instalação
3. **Verificar Permissões**: Certifique-se de que os arquivos de completamento são legíveis
4. **Verificar Configuração do Shell**: Verifique se seu shell está configurado para carregar completamentos

#### Problemas Comuns

**Bash:**
- Certifique-se de que `bash-completion` está instalado
- Verifique se `BASH_COMPLETION_USER_FILE` está definido corretamente

**Zsh:**
- Certifique-se de que `compinit` é chamado
- Verifique se os caminhos de completamento estão em `fpath`

**Fish:**
- Certifique-se de que os completamentos estão em `~/.config/fish/completions/`
- Verifique se o Fish está configurado para carregar completamentos

**PowerShell:**
- Certifique-se de que o módulo está importado
- Verifique se o perfil está carregado

**Elvish:**
- Certifique-se de que os completamentos estão em `~/.elvish/lib/`
- Verifique se o Elvish está configurado para carregar completamentos

## Desenvolvimento

### Adicionar Novos Completamentos

Para adicionar novos completamentos para comandos TTR:

1. **Atualizar Estrutura de Comandos**: Adicione novos comandos à estrutura CLI
2. **Regenerar Completamentos**: Execute `ttr completions <shell>` para gerar novos completamentos
3. **Testar Completamentos**: Verifique se os novos completamentos funcionam corretamente
4. **Atualizar Documentação**: Atualize esta documentação com novos recursos

### Testar Completamentos

Teste completamentos por:

1. **Teste Manual**: Use completamento por tab no seu shell
2. **Teste Automatizado**: Use ferramentas de teste específicas do shell
3. **Teste Multi-Plataforma**: Teste em diferentes sistemas operacionais

### Contribuindo

Ao contribuir para completamentos TTR:

1. **Seguir Padrões do Shell**: Use padrões de completamento padrão
2. **Testar Completamente**: Teste em múltiplos shells e plataformas
3. **Documentar Mudanças**: Atualize documentação para novos recursos
4. **Manter Compatibilidade**: Garanta compatibilidade reversa

## Uso Avançado

### Scripts de Completamento Customizados

Você pode criar scripts de completamento customizados para casos de uso específicos:

```bash
# Completamento customizado para códigos de empresa
_ttr_company_codes() {
    local cur="${COMP_WORDS[COMP_CWORD]}"
    COMPREPLY=($(compgen -W "$(ttr list companies --format json | jq -r '.[].code')" -- "$cur"))
}
complete -F _ttr_company_codes ttr
```

### Integração com Outras Ferramentas

Os completamentos TTR podem ser integrados com outras ferramentas:

- **Integração IDE**: Use completamentos em IDEs que suportam completamento de shell
- **Integração de Scripts**: Use completamentos em scripts de shell
- **Integração de Ferramentas**: Use completamentos com outras ferramentas de linha de comando

## Suporte

Para problemas com completamentos de shell:

1. **Verificar Documentação**: Revise esta documentação
2. **Testar Instalação**: Verifique se os completamentos estão instalados corretamente
3. **Verificar Configuração do Shell**: Certifique-se de que seu shell está configurado corretamente
4. **Reportar Problemas**: Reporte problemas ao projeto TTR

## Exemplos

### Uso Básico

```bash
# Completar comandos
ttr <TAB>
# Mostra: build, create, delete, init, list, migrate, query, report, serve, template, update, validate, workspace

# Completar subcomandos
ttr create <TAB>
# Mostra: company, project, resource, task

# Completar argumentos
ttr create company --name "Minha Empresa" --code <TAB>
# Mostra: MY-COMP, TECH-CORP, etc.
```

### Uso Avançado

```bash
# Completar com contexto
ttr create project --company TECH-CORP --name <TAB>
# Mostra: "Meu Projeto", "Web App", etc.

# Completar caminhos de arquivos
ttr build --output <TAB>
# Mostra: dist/, output/, build/, etc.

# Completar com filtros
ttr list projects --company <TAB>
# Mostra: TECH-CORP, MY-COMP, etc.
```

Isso completa o sistema de completamentos de shell para TTR, fornecendo suporte abrangente para todos os principais shells e plataformas.

