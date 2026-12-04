# Template de harness — Observatorio de Arquitectura de Agentes (UAGRM)

Template para crear un proyecto **desde cero** con el harness completo (Clase 3).
Sigue las tres capas (Clase 1), las seis dimensiones (Clase 2) y el ciclo de mejora (Clase 4).

## Estructura

```
harness-template/
├── README.md          este archivo
├── ENTREGA.md         checklist de lo que hay que entregar
├── bin/
│   ├── harness.sh     bootstrap | sync | audit  (Linux / macOS / Git Bash)
│   └── harness.ps1    lo mismo para Windows PowerShell
└── seed/              ← LA FUENTE CANÓNICA: lo que hereda cada proyecto
    ├── CLAUDE.md          punto de entrada (importa reglas + traspaso)
    ├── HANDOFF.md         traspaso: estado real, cómo correrlo, próximos pasos
    ├── .agents/           el harness del proyecto
    │   ├── AGENTS.md      LAS REGLAS (este es el que se edita)
    │   ├── TOOLS.md       dimensiones 1 y 2: tools y APIs
    │   ├── PERMISSIONS.md dimensión 5: verde / amarillo / rojo
    │   ├── RUNTIME.md     dimensión 6: dónde corre cada cosa
    │   ├── memory/        dimensión 3: los cinco archivos
    │   ├── hooks/         inicio, antes, después y fin (.sh y .ps1)
    │   ├── skills/        procedimientos (trae ciclo-de-mejora)
    │   ├── specs/         plantilla de tarea
    │   └── tests/         test de los hooks
    ├── .claude/settings.json          permisos y hooks (Linux/macOS)
    ├── .claude/settings.windows.json  lo mismo con hooks .ps1 (renombrar a settings.json en Windows)
    └── .harness/          auditorías, propuestas y reportes
```

## Uso

```bash
# 1. Proyecto nuevo (crea la carpeta y copia el seed)
sh bin/harness.sh bootstrap ../mi-proyecto

# 2. Proyecto existente o template actualizado (copia sólo lo que falta, NO pisa lo personalizado)
sh bin/harness.sh sync ../mi-proyecto

# 3. Auditoría: qué falta y qué archivos siguen con TODO sin llenar
sh bin/harness.sh audit ../mi-proyecto
```

En Windows (PowerShell):

```powershell
powershell -ExecutionPolicy Bypass -File bin\harness.ps1 bootstrap ..\mi-proyecto
```

`bootstrap` y `sync` regeneran `AGENTS.md` en la raíz como **copia generada** de `.agents/AGENTS.md`
(para que otras herramientas la lean). **No edites la copia: se pisa.**

## Reglas de oro

1. Si algo está en el template, cambiá el template (`seed/`), no la copia del proyecto.
2. No edites archivos generados (`AGENTS.md` de la raíz).
3. Un agente con skills resuelve casi todo: no armes un flujo de agentes sin necesidad.
4. Sin lección escrita, la próxima sesión repite el error.
