#!/usr/bin/env bash
# Script de instalación automática del Skill de Migración Claude -> Google Antigravity

set -e

echo "🚀 Instalando Skill de Migración a Antigravity en Claude..."

TARGET_DIR="$HOME/.claude/skills/preparar-migracion-antigravity"
mkdir -p "$TARGET_DIR"

# Si corre localmente dentro del repo clonado
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ -f "$SCRIPT_DIR/skills/preparar-migracion-antigravity/SKILL.md" ]; then
    cp "$SCRIPT_DIR/skills/preparar-migracion-antigravity/SKILL.md" "$TARGET_DIR/SKILL.md"
else
    # Descarga directa desde GitHub raw
    curl -fsSL https://raw.githubusercontent.com/CristianLaiun-NextAiBridge/claude-to-antigravity-migration/main/skills/preparar-migracion-antigravity/SKILL.md -o "$TARGET_DIR/SKILL.md"
fi

echo "✅ Skill instalado correctamente en: $TARGET_DIR/SKILL.md"
echo ""
echo "======================================================================"
echo "🎯 PRÓXIMOS PASOS PARA COMPLETAR TU MIGRACIÓN:"
echo "======================================================================"
echo "1. Abre el Chat de Claude (claude.ai o Desktop) y conecta una carpeta."
echo "   Pega este pedido:"
echo "   👉 'Prepará mi migración a Antigravity: parte cuenta.'"
echo ""
echo "2. Abre Claude Code (o tu terminal en la carpeta generada) y pega:"
echo "   👉 'Prepará mi migración a Antigravity: parte local.'"
echo ""
echo "3. Abre Google Antigravity: en Customizations verás tu plugin 'migrated-settings' activo con todo listo."
echo "======================================================================"
