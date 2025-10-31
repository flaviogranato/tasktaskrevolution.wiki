# Instruções para Publicar Wiki

## Preparação Completa ✅

A wiki foi preparada com sucesso em `/tmp/tasktaskrevolution.wiki` com:
- 43 páginas de documentação
- Estrutura completa organizada
- Links ajustados para formato wiki
- Commit pronto para push

## Como Publicar

### Opção 1: Via Interface Web GitHub (Recomendado para primeira vez)

1. Acesse: https://github.com/flaviogranato/tasktaskrevolution/wiki
2. Clique em "Create the first page" ou "New Page"
3. Cole o conteúdo de `Home.md`
4. Salve a página

Isso criará o repositório wiki automaticamente.

### Opção 2: Via Git Push (Após criar primeira página)

Após criar a primeira página via interface web:

```bash
cd /tmp/tasktaskrevolution.wiki
git push -u origin main
```

### Opção 3: Habilitar Wiki e Clonar

1. Vá para: https://github.com/flaviogranato/tasktaskrevolution/settings
2. Na seção "Features", habilite "Wikis"
3. Clone o repositório wiki (será criado automaticamente):
   ```bash
   git clone https://github.com/flaviogranato/tasktaskrevolution.wiki.git
   cd tasktaskrevolution.wiki
   ```
4. Copie os arquivos de `/tmp/tasktaskrevolution.wiki`:
   ```bash
   cp /tmp/tasktaskrevolution.wiki/*.md .
   git add *.md
   git commit -m "docs(wiki): Migrar documentação completa"
   git push
   ```

## Estrutura Criada

- **Home.md** - Página principal
- **Home-EN.md** - Índice em inglês
- **Home-PT.md** - Índice em português
- **Getting Started** (6 páginas)
- **Core Guides** (6 páginas)
- **Additional Guides** (6 páginas)
- **Advanced Guides** (6 páginas)
- **Reference & Support** (6 páginas)
- **Policy Guides** (4 páginas)

**Total: 43 páginas**
