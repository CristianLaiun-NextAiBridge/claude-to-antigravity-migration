---
name: preparar-migracion-antigravity
description: Migra todo de Claude a Google Antigravity en dos partes. En el chat exporta lo de la cuenta (memoria, proyectos, tareas, conectores) y en Claude Code migra lo local y deja armado el plugin de Antigravity. Incluye verificación.
---

# Migración de Claude a Antigravity

## Objetivo

Que la persona siga trabajando en Antigravity con el mismo comportamiento que tenía en Claude: misma memoria, mismas skills, mismos MCP, mismas instrucciones. La migración es completa y lo más automática posible: la persona solo instala esta skill, pega dos pedidos, aprueba permisos e inicia sesión donde haga falta.

Se hace en dos partes porque cada entorno ve cosas distintas:

| Parte | Dónde corre | Qué ve |
| --- | --- | --- |
| A: cuenta | Chat de Claude, en la app de escritorio, con una carpeta conectada | Memoria de claude.ai, proyectos de claude.ai, tareas programadas en la nube, conectores de la cuenta |
| B: local | Claude Code (pestaña Code de la app de escritorio), en "Esta computadora" | `~/.claude`, configuración de Claude Desktop, memoria de Claude Code por proyecto, proyectos locales, artefactos, skills de la cuenta, y `~/.gemini` para escribir el plugin |

Las dos partes escriben en la misma carpeta `migracion-claude/`. El resultado final es un plugin de Antigravity en `~/.gemini/config/plugins/migrated-settings/` más reglas por proyecto en `<proyecto>/.agents/`.

Guía oficial de Antigravity: https://antigravity.google/docs/migration/claude-code/

## Qué parte ejecutar

- Hay herramientas de memoria de claude.ai y no hay acceso libre a los archivos de la computadora → Parte A.
- Corre en Claude Code con acceso a los archivos de la computadora (puede listar la carpeta personal y `~/.claude`) → Parte B.
- El pedido es "verificá mi migración" → Verificación (mejor en Claude Code).
- Si piden una parte en el entorno equivocado, explicarlo en una línea y dar el pedido exacto para el otro entorno.

## Reglas para las dos partes

- **Completa.** No se omite nada por ser personal o sensible: es información de la propia persona, va a su propia computadora y a su propio agente.
- **Secretos.** Nunca mostrarlos en el chat ni en los inventarios. En los archivos de configuración se copian tal cual (por defecto) o como `${VARIABLE}` si la persona lo pide. Si un MCP lee el secreto de una variable de entorno, no copiar el valor: anotar qué variable tiene que existir.
- **Local.** `migracion-claude/` contiene la memoria completa y puede contener credenciales: queda en la computadora de la persona. No subirla a Drive, repositorios ni carpetas compartidas, y avisarlo al cerrar.
- **No destructiva.** No borrar ni modificar la configuración de Claude. Antes de escribir en `~/.gemini`, hacer un respaldo.
- **Sin suposiciones.** Nunca afirmar que algo "no existe" si no se pudo leer. Escribir "no verificable desde este entorno" y asignarlo a la otra parte.
- **Lugar correcto.** Los archivos de la persona se buscan solo con herramientas que actúan en su computadora, nunca en el entorno de la nube del chat.
- **Sin rodeos a protecciones.** Si una carpeta está bloqueada para Claude (por ejemplo, las carpetas de datos de Claude), no leerla por otro medio (capturas, control de pantalla). Se asigna a la parte que sí tiene acceso.
- **Permisos rechazados.** Si un pedido de acceso a una carpeta es rechazado, pedirle a la persona que la conecte a mano con el botón de carpeta de la app y seguir.
- **Skills integradas.** No copiar las skills que trae Claude de fábrica (Word, Excel, PowerPoint, PDF y similares). Tampoco copiar esta skill a Antigravity.
- **Copias exactas.** Los archivos exportados se escriben desde los bytes que devuelve la herramienta, nunca reescribiendo el contenido a mano.

## Parte A: cuenta (chat de Claude)

1. **Carpeta.** Comprobar que hay una carpeta de la computadora conectada al chat. Si no la hay, pedir que conecten una (por ejemplo Documentos o Escritorio). Crear ahí `migracion-claude/`. Escribir los archivos con las herramientas del dispositivo.
2. **Memoria de claude.ai, completa y textual.** Listar todos los archivos de memoria y leerlos completos. Crear `migracion-claude/rules/memoria/`:
   - `perfil-y-preferencias.md` con frontmatter `trigger: always_on`: perfil y preferencias, textuales.
   - Un archivo por cada otro archivo de memoria (`area-<nombre>.md`, `persona-<nombre>.md`, `tema-<nombre>.md`), con frontmatter `trigger: model_decision` y `description` igual a la descripción del archivo de memoria más sus alias. Contenido textual; solo se pueden quitar etiquetas como `[stated]`.
   - `mantenimiento-memoria.md` con `trigger: always_on`: cuando la persona pida recordar, corregir u olvidar algo, o comparta un dato duradero, el agente edita el archivo de memoria que corresponde (o crea uno nuevo con el mismo formato) y borra del todo lo que pida olvidar.
   - Si un archivo supera 24 KB, dividirlo por tema sin recortar. Contar archivos de origen y de destino: tienen que coincidir.
3. **Proyectos de claude.ai.** Por cada proyecto: instrucciones en `migracion-claude/proyectos/<nombre>/.agents/rules/instrucciones.md` (`trigger: always_on`) y los archivos de conocimiento que se puedan descargar en `migracion-claude/proyectos/<nombre>/archivos/`. Así cada proyecto queda como una carpeta que Antigravity puede abrir como proyecto.
4. **Tareas programadas en la nube.** `migracion-claude/tareas-programadas.md` con nombre, frecuencia, prompt completo y si requiere la computadora. En Antigravity se recrean como Automations.
5. **Conectores.** `migracion-claude/conectores.md` con cada conector de la cuenta, su tipo (integrado de Anthropic o con URL propia) y el equivalente sugerido en Antigravity: plugins de Google del Marketplace para Gmail, Drive, Docs, Sheets, Slides y Calendar; plugin Chrome DevTools o navegador del agente para lo que se hacía con Claude in Chrome; servidor MCP remoto (`serverUrl`) para conectores con URL propia; para el resto, buscar en el Marketplace o un MCP del proveedor.
6. **Artefactos compartidos por otras personas.** Listarlos con título y link en `migracion-claude/artefactos-compartidos.md`. No exportarlos salvo pedido explícito; si se exportan, aclarar que son una copia del momento y que conviene avisar a su autor.
7. **Estado.** `migracion-claude/estado-parte-a.md` con lo hecho, los conteos y lo que queda para la Parte B.
8. **Cierre.** Decirle a la persona, en pocas líneas:
   - Abrir la app de escritorio de Claude, pestaña **Code**, entorno **Esta computadora**, carpeta donde quedó `migracion-claude/`.
   - Pegar: `Prepará mi migración a Antigravity: parte local. El paquete está en <ruta de migracion-claude>.`
   - Recordar que la carpeta tiene información personal y queda solo en su computadora.

## Parte B: local (Claude Code)

1. **Arranque.** Leer `migracion-claude/estado-parte-a.md`. Si no existe, avisar que falta la memoria de claude.ai y ofrecer seguir y hacer la Parte A después. Detectar sistema operativo y si Antigravity está instalado (`~/.gemini` existe; `agy --version` si está la CLI). Preguntar en una sola pregunta si los secretos se copian tal cual (por defecto) o como `${VARIABLE}`.
2. **Respaldo.** Copiar `~/.gemini/config` a `migracion-claude/respaldo-gemini-<fecha>/`.
3. **Inventario local** en `migracion-claude/inventario-local.md`, sin valores de secretos:
   - `~/.claude`: `CLAUDE.md`, `skills/`, `agents/`, `commands/`, `settings.json` (hooks y permisos), plugins instalados (excluir los integrados), y `mcpServers` de `~/.claude.json`.
   - Memoria de Claude Code por proyecto: `~/.claude/projects/*/memory/*.md` (sin `MEMORY.md`, que es solo el índice). Deducir la carpeta de cada proyecto a partir del nombre de la carpeta en `projects/`.
   - Proyectos locales: en cada carpeta de proyecto, `CLAUDE.md`, `.claude/` y `.mcp.json`.
   - Configuración de Claude Desktop (`claude_desktop_config.json`). Buscar en todas estas rutas y, si alguna tiene un aviso de que los datos se movieron, seguirlo:
     - macOS: `~/Library/Application Support/Claude/`
     - Windows: `%APPDATA%\Claude\`, `%LOCALAPPDATA%\Claude-Data\*\`, `%LOCALAPPDATA%\Packages\*Claude*\LocalCache\Roaming\Claude\`
     - Linux: `~/.config/Claude/`
   - Para cada MCP, de dónde saca sus secretos (archivo o variable de entorno).
4. **Plugin de Antigravity** en `~/.gemini/config/plugins/migrated-settings/`:
   - `plugin.json` con nombre y descripción.
   - `mcp_config.json` con formato `{"mcpServers": {...}}`: los MCP de Claude Desktop y de `~/.claude.json`, más los conectores con URL propia de `conectores.md` como `serverUrl`. Copiar cada entrada tal cual. Los MCP con transporte SSE (`"type": "sse"` o URL terminada en `/sse`) se convierten al puente `{"command": "npx", "args": ["-y", "mcp-remote", "<url>"]}`. Si dos nombres chocan, prefijo `claude-`. Validar que el JSON sea válido.
   - `skills/`: las skills de la cuenta (desde donde Claude Code las tenga disponibles), las de `~/.claude/skills/` y los comandos de `~/.claude/commands/` convertidos en skills (`$ARGUMENTS`, `$1` y similares pasan a instrucciones en texto). Adaptar las referencias propias de Claude (`mcp__…`, Claude in Chrome, navegador integrado, artefactos, herramientas de subagentes, rutas de Claude) a acciones de Antigravity: el MCP por su nombre, el navegador del agente, subagentes de Antigravity. Si no se conocen los nombres exactos de herramientas de Antigravity, describir la acción en términos genéricos.
   - `agents/`: los subagentes de `~/.claude/agents/`, con `subagent: true`, `mainAgent: false`, sin `model` ni `color`, y herramientas traducidas: `Read`, `Glob`, `Grep` → `read_file`; `Edit`, `MultiEdit` → `edit_file`; `Write` → `write_file`; `Bash` → `run_command`, `manage_task`; `WebSearch`, `WebFetch` → `search_web`. Nombres reservados que no se pueden usar: `self`, `browser`, `research`, `deepagent`, `review-agent`.
   - `rules/`: todos los archivos de `migracion-claude/rules/memoria/` sin cambios, y `~/.claude/CLAUDE.md` como `claude.md` con `trigger: always_on`, sin las líneas que solo tienen sentido en Claude Code. Tope de 24 KB por archivo.
5. **Proyectos.** Para cada proyecto local:
   - `CLAUDE.md` → `<proyecto>/.agents/rules/claude.md` con `trigger: always_on`.
   - Cada archivo de memoria de Claude Code de ese proyecto → `<proyecto>/.agents/rules/<archivo>.md` con `trigger: model_decision` y su descripción.
   - `.mcp.json` → `<proyecto>/.agents/mcp_config.json`.
   - `.claude/launch.json` no se migra: solo sirve para previsualizar en Claude Code.
   - Si el proyecto es un repositorio git, avisar que `.agents/` puede tener información personal y sugerir sumarlo a `.gitignore` si el repositorio es compartido.
6. **Artefactos propios.** Exportarlos todos a `migracion-claude/artefactos/`: docs a Markdown, hojas a .xlsx o CSV, páginas y diseños a HTML. Nombres de archivo sin caracteres especiales. Anotar cuáles son interactivos y guardaban datos en Claude: fuera de Claude pierden ese almacenamiento compartido.
7. **Hooks y permisos.** Si hay hooks con un equivalente claro, escribirlos en `~/.gemini/config/hooks.json`. Si no, dejarlos en pendientes con lo que hacía cada uno.
8. **Pendientes** en `migracion-claude/pendientes-manuales.md`, cada uno con el paso exacto:
   - Reconectar cada conector de `conectores.md` en Antigravity (Marketplace o inicio de sesión del plugin).
   - Recrear cada tarea de `tareas-programadas.md` como Automation de Antigravity, con su prompt.
   - Variables de entorno que deben existir si se migra a otra computadora.
   - Mover `migracion-claude/artefactos/` a una carpeta permanente.
   - Agregar en Antigravity como proyectos las carpetas de proyectos locales y las de `migracion-claude/proyectos/`.
   - Hooks y permisos sin equivalente.
9. **Cierre.** Decirle a la persona qué quedó listo, qué falta (los pendientes) y que siga con la revisión en Antigravity:
   - Customizations → Installed → `migrated-settings`: activarlo si está apagado y revisar en Overview los comandos, el MCP y las reglas.
   - El contador "MCP Servers" de la pantalla general puede marcar 0: solo cuenta los MCP globales, no los de un plugin.
   - Probar en un chat nuevo: una pregunta sobre su perfil ("¿qué sabés de mí y de mi trabajo?"), una consulta de solo lectura con cada MCP y un pedido que dispare una de sus skills.
   - Después, volver a Claude Code y pedir "verificá mi migración a Antigravity".

## Verificación

1. Leer `~/.gemini/config/plugins/migrated-settings/` y las carpetas `.agents/` de cada proyecto.
2. Comparar contra `inventario-local.md`, `estado-parte-a.md`, `conectores.md` y `tareas-programadas.md`: qué llegó, qué falta, si hay JSON inválido, referencias de Claude sin adaptar, MCP con SSE, variables sin completar y si están todos los archivos de memoria con su contenido completo.
3. Pedirle a la persona el resultado de las pruebas en Antigravity (perfil, MCP, skills) si todavía no lo dio.
4. Reportar una tabla corta de estado y los pasos que faltan. No modificar nada sin que la persona lo pida.
