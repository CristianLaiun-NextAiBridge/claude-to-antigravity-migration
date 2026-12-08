# Guía de Migración: De Claude a Google Antigravity 🚀

> 📦 **Repositorio Oficial del Proyecto:**  
> [https://github.com/CristianLaiun-NextAiBridge/claude-to-antigravity-migration](https://github.com/CristianLaiun-NextAiBridge/claude-to-antigravity-migration)  
> *Todo el código fuente, la skill empaquetada (`.zip`), el script instalador y la documentación se encuentran centralizados y versionados en este repositorio.*

Esta guía detalla el procedimiento validado para migrar todo el entorno de trabajo (memoria persistente, servidores MCP, habilidades, subagentes, artefactos y reglas) desde **Claude** hacia **Google Antigravity**.

El proceso toma menos de **10 minutos** y requiere únicamente la ejecución de **dos pedidos asistidos**.

---

## 🛠️ Requisitos Previos y Recursos

- **Google Antigravity** instalado y funcionando en la computadora.
- **Claude Desktop** con la pestaña **Code** habilitada.
- **Repositorio de Migración y Skill:**
  - 🔗 **GitHub (Fuente Oficial):** [https://github.com/CristianLaiun-NextAiBridge/claude-to-antigravity-migration](https://github.com/CristianLaiun-NextAiBridge/claude-to-antigravity-migration)
  - 📥 **Descarga directa del paquete (.zip):** [preparar-migracion-antigravity.zip](https://raw.githubusercontent.com/CristianLaiun-NextAiBridge/claude-to-antigravity-migration/main/preparar-migracion-antigravity.zip)
  - 📂 **Mirror alternativo (Google Drive):** [Carpeta de Google Drive](https://drive.google.com/drive/folders/1VT-8XaXC72KCyUEndK-wvwqUZlBK7H-i)
  - 📄 **Guía interactiva de referencia (Claude Artifact):** [Artifact Md4CtXPjWdsKatJ7hNugy6](https://claude.ai/artifact/Md4CtXPjWdsKatJ7hNugy6)

---

## 🗺️ Arquitectura y Flujo de Datos

```mermaid
flowchart LR
    subgraph Cloud["1A. Nube Anthropic (claude.ai)"]
        M["Memoria Profunda"]
        P["Proyectos Web"]
        T["Tareas y Conectores"]
    end

    subgraph LocalClaude["1B. Disco Local (~/.claude*)"]
        MCP["~/.claude.json (MCPs)"]
        SK["~/.claude/skills/"]
        AG["~/.claude/agents/ & CLAUDE.md"]
    end

    subgraph Bridge["2A. Carpeta Puente Local"]
        DIR["~/Desktop/migracion-claude/"]
    end

    subgraph Engine["2B. Motor de Traducción"]
        CC["Claude Code (Parte B)"]
    end

    subgraph Plugin["3. Plugin de Antigravity"]
        DEST["~/.gemini/config/plugins/migrated-settings/"]
        R1["rules/*.md (always_on & model_decision)"]
        M1["mcp_config.json (SSE a mcp-remote)"]
        S1["skills/ & agents/ (Tools traducidas)"]
    end

    subgraph Runtime["4. Google Antigravity"]
        UI["Customizations -> Toggle ON"]
        MAN["Manual: Reconectar OAuth Google"]
    end

    M & P & T -->|"Pedido A (Chat Claude Desktop)"| DIR
    DIR --> CC
    MCP & SK & AG -->|"Lectura directa de disco"| CC
    CC -->|"Compila y traduce"| DEST
    DEST --- R1 & M1 & S1
    DEST -->|"Detección automática"| UI
    UI -.-> MAN
```

---

## 📋 Proceso Paso a Paso (2 Pedidos)

### Paso 0: Instalar la Skill en Claude
Elige cualquiera de las dos formas:
- **Vía Interfaz:** Abre Claude Desktop ➔ **Configuración (Settings)** ➔ **Skills** ➔ Clic en **Add Skill** y sube el archivo `preparar-migracion-antigravity.zip`.
- **Vía Terminal (1 comando):**
  ```bash
  curl -fsSL https://raw.githubusercontent.com/CristianLaiun-NextAiBridge/claude-to-antigravity-migration/main/install.sh | bash
  ```

---

### Paso 1: Parte A - Datos de la Cuenta (Chat de Claude)
> *Objetivo: Exportar la memoria profunda, tareas en la nube y conectores que residen en los servidores de Anthropic.*

1. En la app de escritorio de Claude, abre un chat normal.
2. Haz clic en el botón de **conectar carpeta** (ícono de carpeta / attachments) y selecciona una carpeta local accesible (por ejemplo, `Escritorio` o `Documentos`).
3. Envía el siguiente mensaje exacto:
   > **`Prepará mi migración a Antigravity: parte de la cuenta`**
4. Claude creará en esa carpeta un directorio llamado **`migracion-claude/`** con tu memoria textualizada, proyectos y un reporte de conectores.

---

### Paso 2: Parte B - Migración Local (Claude Code)
> *Objetivo: Leer tus archivos locales, convertir los servidores MCP, traducir herramientas de agentes y ensamblar el plugin de Antigravity.*

1. En Claude Desktop, ve a la pestaña **Code** (entorno: **Esta computadora**).
2. Asegúrate de estar posicionado en la carpeta donde se creó `migracion-claude/`.
3. Envía el siguiente comando exacto:
   > **`Prepará mi migración a Antigravity: parte local. El paquete está en <ruta de migracion-claude>`**  
   *(Reemplaza `<ruta de migracion-claude>` por la ruta absoluta, ej: `/Users/tu-usuario/Desktop/migracion-claude`)*.
4. Claude Code traducirá automáticamente tus MCPs (incluyendo bridges SSE), convertirá tus skills y armará el plugin listo en:
   `~/.gemini/config/plugins/migrated-settings/`

---

### Paso 3: Activación y Validación en Google Antigravity

1. Abre **Google Antigravity**.
2. Ve a **Settings / Customizations** ➔ **Installed**.
3. Localiza el plugin **`migrated-settings`** y actívalo (toggle en ON).
4. Abre un chat nuevo en Antigravity y valida con tres pruebas rápidas:
   - **Prueba de Memoria:** Pregúntale *"¿Qué sabes de mí, de mi rol y de mi trabajo?"* (debe responder con el contexto exacto que recordaba Claude).
   - **Prueba de MCPs:** Pídele una consulta de lectura con alguno de tus servidores MCP habituales.
   - **Prueba de Skills:** Ejecuta cualquiera de tus comandos o habilidades migradas.

---

### Paso 4: Control Final de Calidad
Vuelve a la pestaña **Code** de Claude y escribe:
> **`verificá mi migración a Antigravity`**

Claude Code hará una auditoría cruzada entre lo que había en tu máquina y lo que quedó configurado en Antigravity, entregándote una tabla de confirmación.

---

## ⚠️ Lo que Queda Manual (Pendientes)

Al finalizar la Parte B, se generará un archivo llamado `migracion-claude/pendientes-manuales.md`. Los puntos que requieren acción humana son:

1. **Reconexión de Conectores Google Workspace:**
   - En Claude se usaban conectores de cuenta para Gmail, Drive, Docs, Sheets, Slides y Calendar.
   - En Antigravity, ve a **Marketplace / Plugins** e instala/inicia sesión en los plugins oficiales de Google Workspace (`gmail`, `gdrive`, `gdocs`, `gsheets`, `gslides`, `gcalendar`). Se conectan con un solo clic de OAuth.
2. **Proyectos de claude.ai:**
   - Si tenías "Proyectos" creados en la web de Claude (`claude.ai/projects`) con instrucciones personalizadas en el panel lateral, esas instrucciones no siempre son accesibles por la API de chat. Deberás copiar el texto de instrucciones a mano en `.agents/rules/` dentro de tu carpeta de proyecto en Antigravity.
3. **Tareas Programadas:**
   - Las tareas periódicas que tenías agendadas en la nube de Claude quedan detalladas en `tareas-programadas.md`. En Antigravity se recrean usando la función de **Automations** (`/schedule`).

---

## 🔒 Consideraciones Críticas de Seguridad y Datos

> [!CAUTION]
> **Privacidad de `migracion-claude/`:**
> Esta carpeta contiene el volcado completo de tu memoria personal, historial de trabajo y configuraciones de acceso. **No la subas a GitHub, Google Drive público ni la compartas por canales de Slack.** Debe quedar estrictamente en el disco local de tu computadora.

> [!NOTE]
> **Artefactos Interactivos con Almacenamiento:**
> Aquellos artefactos interactivos de Claude que guardaban estado en la nube de Anthropic (por ejemplo, tableros o kits con memoria compartida para el equipo) pasarán a funcionar en **modo local** en Antigravity: los datos se guardan en el almacenamiento local de tu navegador y no se sincronizan automáticamente con otros usuarios.

---

## 📌 Próximo Hito: Migración desde OpenAI (ChatGPT / Codex)

> [!IMPORTANT]
> **Pendiente para el equipo:**  
> Este procedimiento cubre el ecosistema **Claude**. El desarrollo homólogo para migrar perfiles, Custom GPTs, instrucciones personalizadas y memoria persistente desde **OpenAI (ChatGPT / Codex)** está actualmente en diseño y será publicado en una fase posterior siguiendo esta misma filosofía de automatización en 2 pasos.
