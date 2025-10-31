#!/bin/bash
echo "🔍 Verificando status da wiki..."
echo ""

# Verificar repositório wiki
echo "1. Verificando repositório wiki:"
curl -s "https://api.github.com/repos/flaviogranato/tasktaskrevolution.wiki" | grep -E '"name"|"full_name"|"html_url"' || echo "   ⚠️  Repositório pode não estar público ainda"

echo ""
echo "2. Verificando URL da wiki:"
echo "   https://github.com/flaviogranato/tasktaskrevolution/wiki"

echo ""
echo "3. Arquivos enviados:"
cd /tmp/tasktaskrevolution.wiki
git log --oneline -1
echo ""
git ls-files | wc -l
echo "   arquivos no repositório"

echo ""
echo "✅ Se todos os checks passarem, a wiki deve aparecer!"
