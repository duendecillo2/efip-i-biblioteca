# Java — espacio de práctica EFIP I

Proyecto mínimo para escribir clases, compilar y ejecutar con el JDK instalado.

## Estructura

```text
1-java/
├── src/          # acá van tus .java
├── out/          # clases compiladas (se genera sola)
├── run.sh        # compila todo y ejecuta una clase
├── Hola.java     # ejemplo ejecutable con ./Hola.java
├── .project      # metadatos para que jdtls reconozca el proyecto
├── .classpath    # src/ como carpeta de código y out/ como salida
├── .settings/    # nivel de Java 25 para jdtls
└── README.md
```

## Compilar y ejecutar

```bash
./run.sh                    # compila todo y ejecuta Main
./run.sh OtraClase          # compila todo y ejecuta OtraClase
./run.sh src/Main.java      # ejecuta el archivo directo, sin pasar por out/
```

> **En esta máquina hay JRE pero no `javac`:** usá el modo archivo (`./run.sh Dia1.java` o `java Dia1.java`). Si llamás a `./run.sh` sin argumentos, ahora cae automáticamente a `java src/Main.java`.

El script compila **todos** los `.java` de `src/` en el modo compilado y después corre la clase indicada.
No hace falta compilar a mano, pero el equivalente es:

```bash
javac -d out src/*.java
java -cp out Main
```

## Correr desde la terminal integrada de Zed

Desde la raíz del proyecto:

```bash
java src/Main.java
```

Eso compila en memoria y ejecuta el archivo. Si hay clases auxiliares en la misma carpeta, las resuelve también. Desde `src/` alcanza con:

```bash
java Main.java
```

Y si querés el flujo compilado:

```bash
./run.sh Main
```

### Ejecutar con `./archivo.java`

Un shebang real (`#!/usr/bin/java`) no funciona en archivos `.java`: el launcher solo reconoce ese mecanismo en archivos **sin extensión** (y hay que pasarle `--source`); si lo probás en un `.java`, ves `illegal character: '#'`. Pero hay un truco que sí funciona y deja el archivo como Java válido: usar como primera línea algo que sea a la vez comentario Java y orden de shell.

```java
///usr/bin/env java "$0" "$@" ; exit $?
```

Al ejecutar `./Hola.java`, el shell lee esa línea, llama a `java` con el propio archivo y sus argumentos, y el `exit` corta la ejecución del shell. Para Java, todo lo que sigue a `///` es un comentario.

```bash
chmod +x Hola.java   # una sola vez
./Hola.java
./Hola.java Ada      # los argumentos llegan a args[]
```

También funciona `java Hola.java` y `javac Hola.java`. Requisitos:

- el archivo debe ser ejecutable (`chmod +x`);
- la clase pública debe llamarse igual que el archivo;
- sirve para un archivo o para varias clases en la misma carpeta; si hay paquetes o carpetas separadas, usá `./run.sh`.

El archivo `Hola.java` de la raíz es el ejemplo que ya funciona con `./Hola.java`. En `src/Main.java` también está aplicado, así que podés correr cualquiera de estas:

```bash
./Hola.java
./src/Main.java
cd src && ./Main.java
```

`./src/Main.java` y `./Main.java` desde `src/` funcionan incluso con clases auxiliares en la misma carpeta (`Semaforo.java`), porque `java` compila en memoria los archivos que necesita. Para un proyecto con paquetes o varias carpetas, usá `./run.sh`.

Si usás `javac` directamente con varias clases, compilá todas juntas:

```bash
javac -d out src/*.java
```

## Cómo agregar una clase

1. Creá el archivo en `src/`, por ejemplo `src/Incidente.java`.
2. La clase pública debe llamarse igual que el archivo:

```java
public class Incidente {
    // atributos, constructor, métodos
}
```

3. Si tiene `main`, ejecutala con `./run.sh Incidente`.

## Reglas que suelen romper la compilación

- El nombre del archivo y el de la clase `public` deben coincidir.
- `main` va exactamente así: `public static void main(String[] args)`.
- Cada llave `{` que abrís tiene que cerrarse.
- Las sentencias terminan con `;`.
- Si usás paquetes (`package ...`), el archivo debe estar en la carpeta que corresponde y se ejecuta con el nombre completo.

## Zed

La extensión **Java** ya está instalada en Zed (v6.8.30). No necesitás ninguna otra extensión para Java: el autocompletado, los errores y la navegación los da `jdtls` (el language server), no una IA.

Abrí esta carpeta como proyecto:

```bash
flatpak run dev.zed.Zed -n /mnt/datos/Documents/siglo21/efip-1/progreso/1-java
```

La primera vez, Zed abre el proyecto en **Restricted Mode** y no arranca `jdtls`. Hacé clic en el icono de advertencia de la barra de título y elegí **Trust** (o buscá `workspace: toggle worktree security` en la paleta de comandos). Sin ese paso no vas a tener autocompletado ni errores de Java.

Los archivos `.project`, `.classpath` y `.settings/` son metadatos para que `jdtls` trate a `src/` como proyecto Java. No hace falta tocarlos.

Como Zed está instalado por Flatpak, no ve el Java del sistema. Por eso el JDK 25 se copió a:

```text
~/.local/share/jdks/openjdk-25
```

y la configuración de Zed ya apunta ahí. También se desactivó `lombok_support` porque la descarga automática de Lombok falla con un 403 de GitHub y no lo usamos en el EFIP.

### Documentación al hacer hover

`jdtls` muestra la firma y el Javadoc de clases, métodos, atributos y variables al pasar el mouse (o con `Ctrl+K Ctrl+I` sobre el símbolo). Para que también aparezca la documentación de la biblioteca estándar, se agregó el `src.zip` del JDK 25 dentro de:

```text
~/.local/share/jdks/openjdk-25/lib/src.zip
```

Si el hover no aparece o muestra solo la firma, reiniciá el language server desde la paleta de comandos (`editor: restart language server`) o cerrá y abrí Zed de nuevo.

Si el hover no aparece, revisá:

- que el archivo esté **guardado** y dentro de `src/` (la carpeta que indexa `jdtls`);
- que el archivo se llame igual que la clase pública (`HelloWorld.java` para `public class HelloWorld`);
- que el símbolo esté completo y sin errores de compilación (`System.out.prin` no tiene documentación; `System.out.println` sí).

Las palabras reservadas (`public`, `class`, `if`, `for`, etc.) no tienen Javadoc; el hover funciona sobre símbolos, no sobre la sintaxis del lenguaje. Para tus propias clases y métodos, escribí un comentario Javadoc y también va a aparecer:

```java
/**
 * Cambia el estado del semáforo.
 * @param nuevoEstado ROJO, AMARILLO o VERDE
 */
public void cambiarA(String nuevoEstado) { ... }
```

### Snippets de Java

Ya están cargados en:

```text
~/.var/app/dev.zed.Zed/config/zed/snippets/java.json
```

Escribí el prefijo y presioná `Tab` (o usá `snippets: insert snippet` desde la paleta de comandos):

| Prefijo | Inserta |
| --- | --- |
| `jscript` | plantilla ejecutable con la primera línea para `./archivo.java` |
| `main` | `public static void main(String[] args)` |
| `clase` | clase pública |
| `ctor` | constructor |
| `sout` | `System.out.println(...)` |
| `soutf` | `System.out.printf(...)` |
| `if`, `ifelse` | bloques condicionales |
| `fori`, `foreach`, `while`, `dowhile` | bucles |
| `switch`, `trycatch` | switch y try/catch |
| `scanner` | `Scanner` para leer del teclado |
| `array`, `list`, `map` | arreglo, `ArrayList`, `HashMap` |

Los snippets se editan en ese mismo archivo o con `snippets: configure snippets` desde la paleta de comandos.

### Sugerencias con IA y Copilot

Las sugerencias inline con IA están apagadas por defecto:

```json
"edit_predictions": {
  "provider": "none"
},
"show_edit_predictions": false
```

Para habilitar Copilot **opcionalmente**, editá:

```text
~/.var/app/dev.zed.Zed/config/zed/settings.json
```

1. Cambiá `"provider": "none"` por `"provider": "copilot"`.
2. Poné `"show_edit_predictions": true` si querés que aparezcan solas; si lo dejás en `false`, podés pedir una predicción manual con `editor: show edit prediction`.
3. Iniciá sesión desde el ícono de Copilot en la barra de estado.

El panel de agentes (opencode, Claude, Copilot CLI) es otra cosa y quedó como estaba.

## Prueba rápida sin archivos

```bash
jshell
```

Sirve para probar expresiones Java sueltas, pero para el EFIP conviene practicar con archivos y clases reales.
