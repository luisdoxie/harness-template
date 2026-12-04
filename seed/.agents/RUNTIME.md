# Dimensión 6 — Runtime: dónde corre cada cosa

> Si no está escrito, el agente asume — y asume mal.

| Componente | Qué declarar | Valor |
|------------|--------------|-------|
| Agente | Herramienta y modelo | TODO |
| Sistema operativo | SO y shell real (`ls -l /bin/sh` o `$PSVersionTable`) | TODO |
| Hooks | Intérprete por SO | Linux/macOS: `sh` (POSIX) · Windows: PowerShell (`.ps1`) |
| Servidores de herramientas (MCP) | Dónde y cómo arrancan | TODO (o "ninguno") |
| Base de datos | Dónde vive y cómo se conecta | TODO (o "ninguna") |
| Tests | Comando y qué necesitan instalado | TODO |

## Verificación de hooks
- Fecha: TODO · Comando: `.agents/tests/test-hooks.sh` · Resultado: TODO
