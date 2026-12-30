# Gestor de permisos Linux (calculadora)

Herramienta interactiva en **Bash** para facilitar la gestión y comprensión de los permisos de archivos en sistemas Linux/Unix. Permite convertir entre formato simbólico y octal, y aplicar cambios reales con `chmod` de forma guiada.

## Características

1. **Conversión de letras a octal**: convierte formatos como `rwxr-xr-x` a `755`.
2. **Conversión de octal a letras**: convierte formatos como `644` a `rw-r--r--`.
3. **Aplicación de permisos**: aplica permisos con `chmod` indicando el octal y la ruta del archivo. El script limpia automáticamente las comillas simples si arrastras el archivo directamente a la terminal, y muestra el resultado con `ls -ld`.

Incluye validación de formato (9 caracteres `rwx-` o 3 dígitos octales) y mensajes de error en color.

## Requisitos

- Linux, macOS o cualquier entorno con Bash (v4.0 o superior recomendada).

## Instalación y ejecución

```bash
chmod +x calculadora_de_permisos.sh
./calculadora_de_permisos.sh
```

Para aplicar permisos a un archivo (opción 3 del menú): escribe el número octal deseado (ej. `755`), arrastra el archivo desde tu gestor de carpetas a la terminal o escribe la ruta manualmente, y el script limpia la ruta y aplica el cambio.

## Glosario rápido

| Permiso | Valor |
|---|---|
| `r` (lectura) | 4 |
| `w` (escritura) | 2 |
| `x` (ejecución) | 1 |
| `-` (sin permiso) | 0 |

Ejemplo común: `755` = `rwxr-xr-x` (dueño: r+w+x, grupo: r+x, otros: r+x).

## Contexto

Herramienta de utilidad para administración de sistemas, creada durante mi formación en Linux (curso IFCD070PO).
