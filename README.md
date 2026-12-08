# Migración de Claude a Google Antigravity 🚀

[![GitHub Repository](https://img.shields.io/badge/GitHub-Repo-blue?logo=github)](https://github.com/CristianLaiun-NextAiBridge/claude-to-antigravity-migration)
[![Manual Completo](https://img.shields.io/badge/Manual-Paso%20a%20Paso-green)](./MANUAL.md)

> 📖 **¿Buscás la guía paso a paso para el usuario final?** Consulta el [**Manual Completo de Migración (MANUAL.md)**](./MANUAL.md).

Este repositorio contiene el **Skill oficial y las herramientas automatizadas** para migrar todo tu entorno desde **Claude (claude.ai, Claude Desktop y Claude Code)** hacia **Google Antigravity**.

El objetivo es que continúes trabajando en Google Antigravity exactamente con el mismo comportamiento, memoria, servidores MCP, habilidades, subagentes e instrucciones que tenías en Claude, sin perder nada en el camino.

---

## 📦 ¿Qué se migra automáticamente?

| Componente | En Claude | En Google Antigravity |
| :--- | :--- | :--- |
| **Memoria persistente** | Memoria profunda de `claude.ai` | Reglas jerárquicas en `~/.gemini/config/plugins/migrated-settings/rules/` con triggers contextuales |
| **Proyectos** | Proyectos y bases de conocimiento de claude.ai | Carpetas de proyecto con `.agents/rules/` listas para abrir en Antigravity |
| **Servidores MCP** | `~/.claude.json`, Claude Desktop y `.mcp.json` | `mcp_config.json` en el plugin de Antigravity (adaptando transportes SSE a `mcp-remote`) |
| **Habilidades (Skills)** | `~/.claude/skills/` y comandos `/` | Skills nativas de Antigravity (`SKILL.md`) con frontmatters estandarizados |
| **Subagentes** | `~/.claude/agents/` | Subagentes de Antigravity con traducción de herramientas (`Bash` ➔ `run_command`, `Edit` ➔ `edit_file`, etc.) |
| **Instrucciones / Reglas** | `CLAUDE.md` | `claude.md` con trigger `always_on` dentro de las reglas de Antigravity |
| **Tareas programadas** | Scheduled tasks en la nube | Reporte para recreación en Automations de Antigravity |

---

## ⚡ Instalación Rápida (1 Comando)

Para instalar el skill de migración en tu entorno local de Claude, abre tu terminal y ejecuta:

```bash
curl -fsSL https://raw.githubusercontent.com/CristianLaiun-NextAiBridge/claude-to-antigravity-migration/main/install.sh | bash
```

*(Alternativa manual: descarga [`preparar-migracion-antigravity.zip`](./preparar-migracion-antigravity.zip) y descomprímelo dentro de `~/.claude/skills/preparar-migracion-antigravity/`)*.

---

## 🎯 Proceso de Migración en 2 Pasos

La migración se divide en dos fases porque la memoria/proyectos de la cuenta viven en la nube de Anthropic, mientras que los MCPs y configs viven en tu máquina local:

```
┌────────────────────────────────────────────────────────┐
│ PASO 1 (Chat de Claude.ai / App de escritorio)         │
│ - Exporta Memoria persistente profunda                 │
│ - Exporta Proyectos de claude.ai y sus archivos        │ ──► Carpeta local
│ - Exporta Tareas programadas en la nube                │     `migracion-claude/`
│ - Inventario de conectores y artefactos                │
└────────────────────────────────────────┬───────────────┘
                                         │
┌────────────────────────────────────────▼───────────────┐
│ PASO 2 (Claude Code / Local en la máquina)             │
│ - Lee `migracion-claude/` y `~/.claude.json`           │
│ - Convierte servidores MCP (y transportes SSE)         │ ──► Plugin Antigravity
│ - Traduce herramientas (Bash->run_command, Edit->etc)  │     `~/.gemini/config/plugins/`
│ - Convierte Skills y Subagentes                        │     `migrated-settings/`
│ - Convierte CLAUDE.md a reglas con triggers            │
└────────────────────────────────────────────────────────┘
```

### Paso 1: Exportar datos de la Cuenta (Chat de Claude)
1. Abre la aplicación de escritorio de Claude (o `claude.ai`).
2. Conecta una carpeta local de tu computadora al chat (por ejemplo tu carpeta de `Documentos`).
3. Envía el siguiente mensaje exacto:
   > **`Prepará mi migración a Antigravity: parte cuenta.`**
4. Claude generará una carpeta local llamada `migracion-claude/` con toda tu memoria, proyectos, artefactos e inventarios.

### Paso 2: Migración Local (Claude Code)
1. Abre **Claude Code** en la pestaña Code (o en tu terminal dentro de la carpeta donde se creó `migracion-claude/`).
2. Envía el siguiente mensaje:
   > **`Prepará mi migración a Antigravity: parte local.`**
3. Claude Code empaquetará automáticamente todos tus MCPs, skills, subagentes y reglas en el plugin de Antigravity:
   `~/.gemini/config/plugins/migrated-settings/`

---

## ✅ Verificación en Google Antigravity

Una vez completado el Paso 2:
1. Abre **Google Antigravity**.
2. Ve a **Settings / Customizations** ➔ **Installed**.
3. Verás el plugin **`migrated-settings`** activo.
4. Abre un nuevo chat y prueba:
   - *"¿Qué sabes de mí y de mi trabajo?"* (para validar que cargó tu memoria y perfil).
   - Ejecutar cualquiera de tus comandos o servidores MCP habituales.

---

## 🔒 Privacidad y Seguridad

- **100% Local:** Toda la información extraída se procesa y almacena únicamente en tu computadora.
- **Protección de Credenciales:** Los tokens y variables de entorno no se exponen en texto plano.
- **Reversible:** Todo se instala dentro de un único plugin aislado (`migrated-settings`). Si en algún momento quieres desinstalarlo, basta con borrar o apagar ese plugin sin afectar el resto de Antigravity.

---

## 📄 Licencia
Distribuido bajo la licencia MIT. Libre para uso, modificación y distribución.
