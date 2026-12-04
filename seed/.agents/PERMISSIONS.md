# Dimensión 5 — Permisos en tres niveles

> Generoso en lectura, cauto en lo que sale de la máquina. Si todo es "preguntar", el agente deja de ser útil.
> Se aplica en `.claude/settings.json` (allow / ask / deny) y en el hook `pre-tool-use`.

## Verde — permitir sin preguntar
- Leer archivos, listar, buscar
- `git status`, `git diff`, `git log`
- Correr tests y lint locales: TODO (comando del proyecto)

## Amarillo — preguntar siempre
- Instalar dependencias (`npm install`, `pip install`, ...)
- `git push`, publicar, desplegar
- Reiniciar servicios o contenedores

## Rojo — prohibido
- Borrados masivos (`rm -rf`), `git reset --hard`, `git push --force`
- Leer o imprimir secretos (`.env`, `*.pem`, `id_rsa`, credenciales)
- Fuerza bruta o escaneos contra sistemas ajenos

## Regla movida de "preguntar" a "permitir"
- Regla: TODO
- Por qué es segura: TODO (¿sólo lectura? ¿sin red? ¿sin ejecución arbitraria? ¿sin secretos?)
