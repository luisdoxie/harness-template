# Reglas del agente — FUENTE (este es el archivo que se edita)

> Capa: proyecto. Lo que aplique a todos los proyectos va al template, no acá.

## Rol del agente en este proyecto (1 línea)
TODO

## El proyecto
- Qué hace: TODO
- Stack y versiones: TODO
- Carpetas principales: TODO

## Al empezar cada sesión
1. Leer `HANDOFF.md` y `.agents/memory/ESTADO.md` (el hook de inicio los muestra).
2. Leer `.agents/memory/LECCIONES.md` y aplicarlas.

## Al trabajar: el ciclo (Clase 4)
Pensar (plan de 3 líneas) → Actuar → **Verificar** (tests, lint, `harness audit`, revisión del cambio) → Repetir si falla → **Aprender** (lección en imperativo en `LECCIONES.md`).
Usar la skill `ciclo-de-mejora`.

## Al terminar cada sesión
1. Actualizar `HANDOFF.md` y `memory/ESTADO.md` con la fecha.
2. Completar la línea de `memory/BITACORA.md` que deja el hook de fin.

## Reglas
- No declarar "verificado" algo que no se pudo ejecutar: escribir "no verificado" y por qué.
- No leer ni imprimir secretos (`.env`, claves, tokens). Las credenciales van en variables de entorno.
- Respetar `.agents/PERMISSIONS.md`.
- TODO: reglas propias del proyecto (patrones, convenciones).

## Mapa del harness
| Dimensión | Archivo |
|-----------|---------|
| 1-2 Tools y APIs | `.agents/TOOLS.md` |
| 3 Memoria | `.agents/memory/` + `HANDOFF.md` |
| 4 Archivos | este mapa |
| 5 Permisos | `.agents/PERMISSIONS.md` + `.claude/settings.json` |
| 6 Runtime | `.agents/RUNTIME.md` + `.agents/hooks/` |
