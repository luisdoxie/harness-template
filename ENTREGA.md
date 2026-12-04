# Checklist de entrega — Proyecto nuevo con harness

**Paso 0. Elegir el proyecto.** Algo chico y real que puedan ejecutar en su máquina.
Escribir en una línea qué hace y cuál es el rol del agente.

## Los cinco pasos del alta (Clase 3)

- [ ] 1. Correr `harness bootstrap <proyecto>` y `harness audit` → guardar la salida en `.harness/auditorias/AAAA-MM-DD-inicial.txt`
- [ ] 2. Llenar los archivos base: `.agents/AGENTS.md`, `memory/IDENTIDAD.md`, `memory/PREFERENCIAS.md`, `memory/ESTADO.md`, `HANDOFF.md`, `.agents/PERMISSIONS.md`
- [ ] 3. Agregar al menos una skill propia que el proyecto necesite de verdad
- [ ] 4. Configurar los hooks en su sistema operativo y correr `.agents/tests/test-hooks.sh` (o `.ps1`)
- [ ] 5. Ajustar `.agents/TOOLS.md`: sólo las tools que el proyecto usa

## Evidencia que se pide

- [ ] Auditoría **antes** y **después** en `.harness/auditorias/` (el número de TODO debe bajar a 0)
- [ ] `.agents/hooks.log` con líneas reales de las 4 fases (start, pre, post, stop)
- [ ] Una regla movida de "preguntar" a "permitir", con su justificación en `PERMISSIONS.md`
- [ ] Un ciclo completo (Clase 4) en una tarea chica: plan → acción → 4 verificaciones → lección
- [ ] Al menos **2 lecciones** en `memory/LECCIONES.md`, en imperativo
- [ ] `HANDOFF.md` escrito como si mañana lo tomara otra persona
- [ ] Una propuesta de mejora al template en `.harness/propuestas/`
- [ ] `git init` y commits con el historial del trabajo
