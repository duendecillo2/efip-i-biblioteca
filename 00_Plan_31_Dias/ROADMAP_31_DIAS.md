# EFIP I — Roadmap de 31 días (2,5 h/día)

**Objetivo:** aprobar el EFIP I (escrito + oral). **Tiempo:** 31 días × 150 min = 77,5 h.
**Orden:** (1) Java + POO + Algoritmos → (2) Base de Datos → (3) Análisis y Diseño → (4) Comunicaciones + SO de contingencia → (5) Simulacros.
**Ubicación:** esta carpeta (`efip-1/00_Plan_31_Dias/`). Todas las rutas de abajo son relativas a la raíz `efip-1/`.

> Nota: aunque pediste ese orden, incluí 3 días de Comunicaciones y 1 de SO porque el programa oficial del EFIP tiene 4 módulos y el diagrama de red aparece en mesas reales. Si tu mesa confirmada no toma Comunicaciones, usá esos días para reforzar Análisis/Diseño.
>
> Si arrancás el 21/12, el Día 31 cae el 20/1 y te quedan 15 días hasta el examen. Esos 15 días son **colchón**: recuperar días caídos, repasar errores y hacer 2–3 simulacros extra. No agregues temas nuevos.

---

## Estructura fija de cada día (150 min)

1. **15′ Recall activo:** hoja en blanco, sin apuntes: escribir de memoria lo de ayer + 1 error de hace 3 días + 1 pregunta trampa.
2. **40′ Estudio activo:** leer lo asignado con preguntas guía; hacer una **ficha de 1 página** (no subrayar pasivamente).
3. **10′ Pausa.**
4. **50′ Práctica deliberada:** ejercicios a mano o en Java, cronometrados y sin mirar la solución.
5. **25′ Feynman + corrección:** explicar en voz alta como si le enseñaras a alguien que no sabe; comparar con la solución; autoexplicar cada error.
6. **10′ Registro de errores:** error → por qué me equivoqué → regla correcta → cómo lo re-testo en 3 días.

**Técnicas que se usan todos los días:** recall activo, Feynman, práctica deliberada, autoexplicación, ejemplos y contraejemplos, repetición espaciada (errores D-1/D-3/D-7), registro de errores y mini-simulacros.

### Registro de errores (plantilla para copiar en hoja o archivo)

| Fecha | Qué me equivoqué | Por qué (causa) | Regla correcta | Re-test (fecha) | Estado |
|---|---|---|---|---|---|
| | | | | | |

### Rutas base (leyenda)

- `[M1]` = `02_Material_Oficial/EFIP_I_Materiales_y_Experiencia/02_Modulos_y_resumenes/EFIP_I_Modulo_1_Analisis_y_Diseno.pdf`
- `[M2]` = `02_Material_Oficial/EFIP_I_Materiales_y_Experiencia/02_Modulos_y_resumenes/EFIP_I_Modulo_2_Java_POO_y_Algoritmos.pdf`
- `[M3]` = `02_Material_Oficial/EFIP_I_Materiales_y_Experiencia/02_Modulos_y_resumenes/EFIP_I_Modulo_3_Base_de_Datos_y_SQL.pdf`
- `[M4]` = `02_Material_Oficial/EFIP_I_Materiales_y_Experiencia/02_Modulos_y_resumenes/EFIP_I_Modulo_4_Comunicaciones_y_Redes.pdf`
- `[GUIA]` = `02_Material_Oficial/EFIP1-guia-y-ejemplos.pdf`
- `[NOTAS]` = `02_Material_Oficial/EFIP_I_Materiales_y_Experiencia/01_Programa_y_notas/Notas EFIP I-1.pdf`
- `[POO]` = `03_Canon_Siglo21/02_Programacion/poo-y-taller-alg-1/` (archivos **sin** sufijo `-1` = POO)
- `[TALLER]` = `03_Canon_Siglo21/02_Programacion/poo-y-taller-alg-1/` (archivos **con** sufijo `-1` = Taller de Algoritmos)
- `[ADS]` = `03_Canon_Siglo21/01_Analisis_y_Diseno/diseño-de-sistemas/`
- `[BD]` = `03_Canon_Siglo21/03_Base_de_Datos/base-de-datos/`
- `[COM]` = `03_Canon_Siglo21/04_Comunicaciones/comunicaciones/`
- `[EJ]` = `04_Ejercicios/01_Analisis_Y_Diseno/`
- `[OTROS]` = `04_Ejercicios/`
- `[SO]` = `05_Contingencia_SO/UP_Sistemas_Operativos_Seleccion/`
- `[JAVA]` = `06_Practica_Java/` (tu proyecto Java)

**Regla de oro:** una sesión = un archivo elegido antes de empezar. No navegues el repo durante el estudio.

---

## BLOQUE 1 — Java, POO y Algoritmos (Días 1–9)

### DÍA 1 — Diagnóstico + Java básico
**Qué hacer (150′):** 15′ recall diagnóstico en hoja en blanco (escribí qué es clase, objeto, herencia y polimorfismo, u el código mínimo de una clase con `main`; marcá lo que no sabés). 40′ leer Java básico (tipos, operadores, control de flujo, arrays) y hacer ficha. 10′ pausa. 50′ escribir y ejecutar en `[JAVA]`: (a) contar positivos/negativos/ceros de un array, (b) imprimir pares. Ejecutá con `java Dia1.java` o `./run.sh Dia1.java` (esta máquina tiene JRE, no `javac`; no uses el modo compilado). 25′ Feynman: explicar “tipo primitivo vs objeto” y “`==` vs `equals`”; predecir la salida de 5 fragmentos y corregir. 10′ abrir registro de errores con 3 dudas.
**Enfoque:** perder el miedo a leer y ejecutar Java; se evalúa más leer/explicar código que memorizar sintaxis.
**Qué se espera de mí:** 2 programas escritos y ejecutados; explicar en 1 min tipos, control de flujo y `==` vs `equals`; registro de errores iniciado.
**Qué leer:** `[M2]` sección Java (guía aplicada + vocabulario esencial); `[POO]` Módulo 1 Lecturas 3 y 4 (sintaxis; variables y constantes); Lecturas 1–2 solo hojeadas.
**Video opcional (máx. 15′):** [ES] Píldoras Informáticas, Curso Java 2026 (primeras lecciones: tipos, operadores, condicionales, bucles) — https://www.youtube.com/playlist?list=PLU8oAlHdN5BkZGxKRSIppWcMTzcRtQHXC; [EN] Bro Code, Java Full Course (primeros capítulos) — https://www.youtube.com/watch?v=xTtL8E4LzTQ.
**Qué ejercicios hacer:** en `[JAVA]` crear `Dia1.java` con los dos programas; predecir salida de 5 fragmentos; clasificar 10 afirmaciones (primitivo vs referencia); anotar en el registro los errores de compilación/ejecución.

### DÍA 2 — Clases, objetos, encapsulamiento, constructores, static, this
**Qué hacer (150′):** 15′ recall (escribir de memoria una clase con atributo privado, constructor y getter). 35′ estudiar clase/objeto, atributos, métodos, constructor, `private`/`protected`/`public`, `static`, `this`, encapsulamiento; ficha con ejemplo. 10′ pausa. 60′ programar: clase `Dispositivo` (id, ubicacion, activo; constructor; getters/setters; `activar()`/`desactivar()`), agregar contador `static`, y refactorizar una clase mal encapsulada (atributos públicos). 20′ Feynman: “qué es encapsular y por qué no dejar todo público”, “`static` vs instancia”, “qué hace `this`”; corregir. 10′ registro de errores.
**Enfoque:** encapsulamiento y ciclo de vida del objeto; no confundir `static` con estado de instancia.
**Qué se espera de mí:** una clase Java coherente que compile; explicar `private`/`protected`/`public`, `this` y `static`; detectar y corregir una violación de encapsulamiento.
**Qué leer:** `[M2]` sección “Clases y objetos”; `[POO]` Módulo 2 Lecturas 1 y 2; `[POO]` Módulo 3 Lectura 2 (Encapsulamiento).
**Video opcional (máx. 15′):** [EN] Kunal Kushwaha, “OOP 1 — Classes, Objects, Constructors, Keywords” — https://www.youtube.com/watch?v=BSVKUk58K6U (por tramos) o [ES] Charly Cimino, “OBJETOS (POO) desde -10 en Java” (playlist; encapsulamiento, public/private, this, constructor, static) — https://www.youtube.com/playlist?list=PLOw7b-NX043aSC7ZNtEuVfY8xZoNzVqdJ.
**Qué ejercicios hacer:** escribir `Dispositivo.java` y `Semaforo.java`; refactorizar la clase mal encapsulada justificando cada cambio; 5 preguntas de salida/corrección de código; explicar por qué el contador estático es de la clase.

### DÍA 3 — Herencia, composición, sobrecarga y sobrescritura
**Qué hacer (150′):** 15′ recall (static, this, encapsulamiento + re-test de un error del Día 1). 35′ estudiar `extends`, `super`, `@Override`, sobrecarga vs sobrescritura, herencia vs composición (“es un” vs “tiene un”); ficha con ejemplo. 10′ pausa. 60′ programar jerarquía `Dispositivo` → `Semaforo`, `SensorClima`; sobrescribir `getTipo()`/`realizarTarea()`; agregar un método sobrecargado; crear `EstacionClimatica` que **compone** un `SensorClima`; dibujar el diagrama de clases a mano. 20′ Feynman: “cuándo heredar y cuándo componer” con el caso; predecir salidas. 10′ registro de errores.
**Enfoque:** reutilización y especialización; la composición como alternativa a la herencia.
**Qué se espera de mí:** jerarquía de 3 clases compilando; explicar `super` y `@Override`; distinguir sobrecarga de sobrescritura; justificar herencia vs composición con el ejemplo.
**Qué leer:** `[M2]` sección POO (clases, herencia, polimorfismo); `[POO]` Módulo 2 Lectura 3 (Abstracción y polimorfismo); `[POO]` Módulo 3 Lectura 1 (Aplicando polimorfismo en Java).
**Video opcional (máx. 15′):** [EN] Kunal Kushwaha, “OOP 3 — Inheritance, Polymorphism, Encapsulation, Abstraction” — https://www.youtube.com/watch?v=46T2wD3IuhM (por tramos) o [ES] Charly Cimino, “HERENCIA (extends) en Java” — https://www.youtube.com/watch?v=wVE9o9lnfzA (y en su playlist: SUPER, SOBRECARGA, Sobrescritura).
**Qué ejercicios hacer:** programar la jerarquía y la clase compuesta; 6 preguntas conceptuales; 3 trazados de código “¿qué imprime?”; corregir un caso donde se hereda solo para reutilizar código.

### DÍA 4 — Clases abstractas, interfaces y polimorfismo
**Qué hacer (150′):** 15′ recall (herencia/super/override + error D-3). 35′ estudiar clase abstracta (no se instancia; puede tener constructor, atributos, métodos concretos y abstractos), interfaz (contrato; métodos), polimorfismo (referencia base → objeto derivado; despacho dinámico), cuándo usar cada una; ficha comparativa. 10′ pausa. 60′ programar: convertir `Dispositivo` en abstracta con `realizarTarea()`; crear interfaz `Notificable`; hacer que `SensorClima` implemente la interfaz; recorrer `ArrayList<Dispositivo>` llamando `realizarTarea()`. 20′ Feynman: “¿por qué no se puede instanciar una abstracta?”, “abstracta vs interfaz”; corregir. 10′ registro de errores.
**Enfoque:** distinguir abstracción (compartir estado/código) de contrato (interfaz); polimorfismo en código real.
**Qué se espera de mí:** escribir abstracta + interfaz + 2 subclases; explicar por qué falla `new Dispositivo()`; justificar cuándo usar cada una y mostrar polimorfismo funcionando.
**Qué leer:** `[M2]` sección “Clases, constructores, acceso, herencia, abstracción, interfaces y polimorfismo”; `[POO]` Módulo 3 Lecturas 3 y 4.
**Video opcional (máx. 15′):** [EN] Kunal Kushwaha, “OOP 5 — Abstract Classes, Interfaces, Annotations” — https://www.youtube.com/watch?v=rgHZa7-Dibg (por tramos) o [ES] Charly Cimino, “INTERFACES (implements) en Java” — https://www.youtube.com/watch?v=aKf8ivfyxnI.
**Qué ejercicios hacer:** código abstracta/interfaz/subclases; corregir 3 errores de compilación típicos; 8 preguntas cortas; trazar polimorfismo (qué método se ejecuta y por qué).

### DÍA 5 — Arrays, String, ArrayList, comparación y excepciones
**Qué hacer (150′):** 15′ recall (abstracta vs interfaz + polimorfismo). 35′ estudiar arrays vs `ArrayList`, inmutabilidad de `String`, `equals`/`==`, `toString`, excepciones (`try`/`catch`/`finally`, `throw`/`throws`, checked vs unchecked, comunes); ficha. 10′ pausa. 60′ programar: `ArrayList<Dispositivo>` (agregar, recorrer, contar por tipo, buscar); ejercicio de `String` (separar/ comparar); capturar una excepción por entrada inválida. 20′ Feynman: “qué pasa si no capturo una excepción”, “checked vs unchecked con ejemplo”; corregir 5 salidas. 10′ registro de errores.
**Enfoque:** colecciones y errores: escribir código robusto y explicar por qué se rompe.
**Qué se espera de mí:** 3 métodos con `ArrayList`/`String` funcionando; 2 bloques `try/catch`; explicar por qué `==` falla con Strings y qué excepción se lanza en cada caso.
**Qué leer:** `[M2]` sección “Arreglos, ArrayList, String, comparación, excepciones y archivos” (primera parte); `[POO]` Módulo 4 Lecturas 1, 2 y 3.
**Video opcional (máx. 15′):** [ES] Charly Cimino, “ARRAYLIST en Java” — https://www.youtube.com/watch?v=MT77xTj76xE; [ES] TodoCode, “EXCEPCIONES en JAVA POO | TRY y CATCH” — https://www.youtube.com/watch?v=VHy6xFXJ1Rw; [EN] Coding with John, “Exception Handling in Java” — https://www.youtube.com/watch?v=1XAfapkBQjk.
**Qué ejercicios hacer:** 3 métodos con `ArrayList`/`String`; 2 `try/catch`; 5 predicciones de salida; encontrar y corregir el bug en 2 fragmentos.

### DÍA 6 — Archivos en Java + integración de POO
**Qué hacer (150′):** 15′ recall (excepciones, `ArrayList`, `equals` + error D-3). 30′ estudiar lectura/escritura de archivos (`FileReader`/`FileWriter`, `BufferedReader`, `try-with-resources`, `IOException`); ficha. 10′ pausa. 65′ programar: leer un archivo `dispositivos.txt` (`tipo,ubicacion,estado`) y cargarlo en `ArrayList<Dispositivo>`; filtrar activos y escribir un reporte; resolver un ejercicio integrador de completar clase (por ejemplo `CamaraSeguridad` del `[M2]`) y predecir salida. 20′ Feynman: explicar el flujo de lectura, el despacho polimórfico y una excepción; corregir. 10′ registro.
**Enfoque:** integrar POO + colecciones + excepciones + archivos en un programa chico; leer código ajeno.
**Qué se espera de mí:** programa que lee y escribe archivos con manejo de errores; completar una subclase que extiende una abstracta; explicar por qué el código compila o no.
**Qué leer:** `[M2]` sección “Archivos” y ejemplo de código de `CamaraSeguridad`; `[POO]` Módulo 4 Lectura 4 (Manipulación de archivos).
**Video opcional (máx. 15′):** [EN] Coding with John, “Java File Input/Output” — https://www.youtube.com/watch?v=ScUJx4aWRi0 o [ES] Píldoras Informáticas, “Streams I. Accediendo a ficheros. Lectura” — https://www.youtube.com/watch?v=etQN4EfYN7k.
**Qué ejercicios hacer:** programa lector/escritor de archivos; completar la clase `CamaraSeguridad`; 4 preguntas de lectura de código; 5 preguntas conceptuales de excepciones/archivos.

### DÍA 7 — Algoritmos I: complejidad, búsqueda, recursión, pilas y colas
**Qué hacer (150′):** 15′ recall (mapa de POO: pilares, excepciones + errores D-3). 35′ estudiar Big-O, búsqueda lineal/binaria, recursión (caso base/recursivo), pilas (LIFO) y colas (FIFO): operaciones, usos e implementación con array/ArrayList y con lista enlazada. 10′ pausa. 60′ programar en `[JAVA]`: `Pila` con array (push/pop/peek/isEmpty) y `Cola` (enqueue/dequeue/tamano); trazar operaciones; buscar binariamente en un arreglo ordenado; factorial y suma recursiva. 20′ Feynman: pila vs cola con ejemplos, por qué binaria requiere orden, por qué recursión necesita caso base; corregir. 10′ registro.
**Enfoque:** estructuras lineales básicas y costo de operaciones; saber elegir estructura.
**Qué se espera de mí:** implementar pila y cola; clasificar 10 bloques en O(); explicar cuándo usar pila/cola y el riesgo de recursión sin base.
**Qué leer:** `[M2]` sección “Ordenación y complejidad” y conceptos de algoritmos; `[TALLER]` Módulo 2 Lecturas 1-1 a 4-1 (pilas y colas); para Big-O/búsqueda usar `[M2]`.
**Video opcional (máx. 15′):** [ES] Chio Code, “Recursividad | FÁCIL de entender y visualizar” — https://www.youtube.com/watch?v=YwRjEOFxvO0; [EN] Coding with John, “Binary Search in Java” — https://www.youtube.com/watch?v=NFhOrxtXXcM; pilas/colas: [EN] Kunal Kushwaha, “Stacks and Queues Complete Tutorial” — https://www.youtube.com/watch?v=rHQI4mrJ3cg o [ES] makigas, “Estructuras de datos” (videos 5–10) — https://www.youtube.com/playlist?list=PLTd5ehIj0goMTSK7RRAPBF4wP-Nj5DRvT.
**Qué ejercicios hacer:** implementar `Pila` y `Cola`; 10 clasificaciones de complejidad; trazar búsqueda binaria; 4 ejercicios de recursión; predicción de salidas con pilas/colas.

### DÍA 8 — Algoritmos II: listas enlazadas + ordenamientos
**Qué hacer (150′):** 15′ recall (pila/cola, Big-O, errores). 35′ estudiar listas enlazadas (nodo, enlaces, inserción/borrado/recorrido; simple, doble, circular, ordenada; iteradores) y ordenamientos: inserción, Shellsort, Mergesort y Quicksort (idea + complejidad). 10′ pausa. 60′ programar una lista simple (`Nodo`, `agregar`, `eliminar`, `imprimir`); trazar a mano cada ordenamiento con `[5, 2, 9, 1, 6]`; completar tabla comparativa (idea, mejor/peor, ¿estable?). 20′ Feynman: “¿Quick o Merge?” “¿cuándo lista y cuándo arreglo?”; corregir. 10′ registro.
**Enfoque:** entender la mecánica del puntero y de las particiones/mezclas, no memorizar código.
**Qué se espera de mí:** implementar lista simple; explicar y trazar los 4 ordenamientos; elegir estructura para 5 problemas; tabla de complejidad escrita de memoria.
**Qué leer:** `[M2]` sección de algoritmos; `[TALLER]` Módulo 3 Lecturas 1-1 y 4-1 (listas simples y dobles/circulares/ordenadas); `[TALLER]` Módulo 4 Lecturas 1-1 a 4-1 (inserción, Shell, Merge, Quick) como referencia del código.
**Video opcional (máx. 20′):** [ES] makigas, “Listas enlazadas en Java (COMPLETO)” — https://www.youtube.com/watch?v=TjlPQPRfWFk; ordenamientos: [EN] Abdul Bari, Algorithms (1.8.1, 1.8.2, 2.7.2, 2.7.3, 2.8.1, 2.8.2) — https://www.youtube.com/playlist?list=PLDN4rrl48XKpZkf03iYFl-O29szjTrs_O; Shellsort: [EN] Geekific — https://www.youtube.com/watch?v=IViqgakt-Eg; [ES] Chio Code, “Análisis y Diseño de Algoritmos” (playlist) — https://www.youtube.com/playlist?list=PLfBtpqIBIz7oigjkp6SIKYbz2AkAEqFIE.
**Qué ejercicios hacer:** `ListaSimple.java`; 4 trazados de ordenamiento; tabla de complejidades; 8 preguntas cortas; elegir estructura para 5 escenarios y justificar.

### DÍA 9 — Mini-simulacro Java/Algoritmos + oral
**Qué hacer (150′):** 15′ recall total del bloque en hoja en blanco (POO, excepciones, estructuras, complejidad). 20′ repasar registro de errores y completar huecos. 10′ pausa. 60′ mini-simulacro cronometrado: leer un fragmento Java y predecir salida, corregir errores, escribir una clase con herencia/abstracta/interfaz, explicar lista vs arreglo, pila vs cola, complejidad de Quick/Merge y trazar un ordenamiento. 35′ autocorregir con apuntes y defender oralmente 6 preguntas (“abstracta vs interfaz”, “sobrecarga vs sobrescritura”, “ArrayList vs arreglo”, “pila vs cola”, “lista vs arreglo”, “Quick vs Merge”). 10′ registro y lista de 5 puntos débiles.
**Enfoque:** recuperar sin apuntes y bajo tiempo; detectar qué falta antes de pasar a BD.
**Qué se espera de mí:** completar el mini-simulacro; explicar cada respuesta en 30–60 s; puerta del bloque superada (si no, anotar para los días de repaso).
**Qué leer:** `[M2]` completo como repaso; registro de errores propio. Opcional: mirar el formato de `[OTROS]/02_Programacion/UP_Laboratorio_I/Primer Parcial/Parcial 2023/`.
**Qué ejercicios hacer:** mini-simulacro escrito por vos o tomado del `[M2]`; rehacer los 5 ejercicios fallados; 6 respuestas orales grabadas o en voz alta.

---

## BLOQUE 2 — Base de Datos (Días 10–17)

### DÍA 10 — Modelo relacional, claves, integridad y álgebra relacional
**Qué hacer (150′):** 15′ recall inicial: tabla/fila/columna, PK, FK (traer errores del bloque anterior). 40′ estudiar modelo relacional (relación, tupla, atributo, dominio, esquema), PK/FK/candidata, integridad (entidad, referencial, dominio), álgebra relacional (σ, π, ∪, −, ×, ⋈, ρ). 10′ pausa. 50′ práctica: para el caso `Dispositivo`/`Incidente`/`Operador`/`Zona` identificar PK/FK y escribir 6 expresiones de álgebra; resolver 5 ejercicios de `[OTROS]/03_Base_de_Datos/UP_Bases_de_Datos/Módulo06/AlgebraRelacional.pdf` o TPMódulo6. 25′ Feynman: explicar cada operador con una tabla chica y PK vs FK; autocorregir. 10′ registro.
**Enfoque:** vocabulario relacional y operaciones; la base para SQL y DER.
**Qué se espera de mí:** identificar claves y restricciones; escribir 6 consultas de álgebra; explicar con ejemplo σ, π y ⋈.
**Qué leer:** `[M3]` sección modelo relacional/álgebra; `[BD] modulos/m1l1.pdf` a `m1l4.pdf`; opcional `[BD] resumen-bd-parcial1.pdf`.
**Video opcional (máx. 15′):** [EN] Decomplexify, “Database Keys Made Easy” (https://www.youtube.com/watch?v=8wUUMOKAK-c) o [ES] Denisse VM, “Álgebra Relacional. Operaciones con ejemplos” (https://www.youtube.com/watch?v=580_6ySKy4Q); [EN] Neso Academy, “Relational Algebra” (playlist: https://www.youtube.com/playlist?list=PLBlnK6fEyqRiXuITH4oB-wk2mjEADVHwU).
**Qué ejercicios hacer:** 8 preguntas conceptuales; 6 expresiones de álgebra sobre el caso; 5 identificaciones de PK/FK; 3 ejercicios de `[OTROS]/03_Base_de_Datos/UP_Bases_de_Datos/Módulo06/TPMódulo6.pdf`.

### DÍA 11 — DER, cardinalidades y paso a tablas
**Qué hacer (150′):** 15′ recall (álgebra y claves + error D-3). 35′ estudiar entidades, atributos, relaciones 1:1, 1:N, N:M, participación opcional/obligatoria y notación pata de gallo; reglas de transformación a tablas (FK en el lado muchos, tabla intermedia para N:M). 10′ pausa. 55′ práctica: dibujar el DER del caso (`Dispositivo 1:N Incidente`, etc.) con cardinalidades y pasarlo a tablas con PK/FK; hacer lo mismo con 2 casos de `[GUIA]` (ejercicios 1 y 2) tapando la solución. 25′ Feynman: “¿por qué la FK va en el lado muchos?”, “¿cuándo tabla intermedia?”, leer multiplicidades en voz alta; corregir. 10′ registro.
**Enfoque:** traducir reglas del negocio a relaciones; justificar cada cardinalidad.
**Qué se espera de mí:** DER en pata de gallo + tablas relacionales con PK/FK; leer una multiplicidad y explicar qué significa; justificar dónde va cada FK.
**Qué leer:** `[M3]` sección DER; `[BD] modulos/Módulo 2 - Lectura 4.pdf` (DER); `[BD] modulos/Módulo 2 - Lectura 1.pdf` (análisis y diseño); `[GUIA]` secciones DER de los ejercicios.
**Video opcional (máx. 20′):** [EN] Decomplexify, “Entity Relationship Diagrams” (https://www.youtube.com/watch?v=LowjDtiNlk4) o [ES] Pepe Lluyot, “Transformación de entidad-relación al Modelo Relacional” (https://www.youtube.com/watch?v=i5c6oREVRFo); [ES] Lucid Español, “ERD Tutorial” (https://www.youtube.com/watch?v=TKuxYHb-Hvc).
**Qué ejercicios hacer:** DER + tablas del caso; 2 DER de la guía; 5 preguntas de cardinalidad; 1 ejercicio de `[OTROS]/03_Base_de_Datos/UP_Bases_de_Datos/Módulo02` (Práctica del Módulo 2).

### DÍA 12 — Normalización 1FN, 2FN, 3FN y anomalías
**Qué hacer (150′):** 15′ recall (DER/PK/FK). 35′ estudiar dependencia funcional, 1FN (atómico, sin grupos repetidos), 2FN (sin dependencia parcial cuando la PK es compuesta), 3FN (sin dependencia transitiva) y anomalías de inserción/actualización/borrado. 10′ pausa. 55′ práctica: partir de una tabla plana de `Incidente` (con datos del dispositivo repetidos y varios incidentes en una fila) y normalizar paso a paso hasta 3FN; resolver 2 ejercicios de `[OTROS]/03_Base_de_Datos/UTN_Base_de_Datos_TPs/3) normalización/Ejercicios Normalización resueltos.docx` tapando la solución y 2 de `[OTROS]/03_Base_de_Datos/UP_Bases_de_Datos/Módulo04/Práctica Normalización.pdf`. 25′ Feynman: explicar las 3 formas con el mismo ejemplo y por qué se elimina cada redundancia; corregir. 10′ registro.
**Enfoque:** saber justificar cada descomposición, no solo nombrar 1FN/2FN/3FN.
**Qué se espera de mí:** normalizar una tabla con ejemplos distintos; nombrar qué forma viola una tabla dada; explicar una anomalía concreta.
**Qué leer:** `[M3]` sección normalización; `[BD] modulos/Módulo 2 - Lecturas 2 y 3`; opcional `[OTROS]/03_Base_de_Datos/UTN_Base_de_Datos_TPs/3) normalización/BD clase 7 - Teoría Normalización.docx` si necesitás.
**Video opcional (máx. 20′):** [EN] Decomplexify, “Learn Database Normalization - 1NF, 2NF, 3NF, 4NF, 5NF” (https://www.youtube.com/watch?v=GFQaEYEc8_8) o [ES] TodoCode, “NORMALIZACIÓN en BASES DE DATOS | MASTER CLASS” (https://www.youtube.com/watch?v=kvt2wE-q-yY); alternativa breve: [ES] Bluuweb (https://www.youtube.com/watch?v=D_Alt-GY-xo).
**Qué ejercicios hacer:** 1 tabla plana normalizada propia (la del caso); 4 normalizaciones del repo; 5 preguntas “¿qué forma viola y por qué?”; 3 búsquedas de anomalía.

### DÍA 13 — SQL I: SELECT, filtros, agregación y GROUP BY
**Qué hacer (150′):** 15′ recall (normalización). 35′ estudiar subconjuntos SQL (DDL/DML/DCL/TCL), sintaxis de `SELECT`, `DISTINCT`, `WHERE` (`IN`, `BETWEEN`, `LIKE`, `IS NULL`), `ORDER BY`, funciones `COUNT/SUM/AVG/MIN/MAX`, `GROUP BY`, `HAVING`. 10′ pausa. 55′ práctica: sobre el esquema del caso, escribir 12 consultas (incidentes pendientes ordenados, conteo por dispositivo, dispositivos con más de 2 incidentes, promedio de mediciones, filtros con `LIKE`/`IS NULL`, etc.). 25′ Feynman: orden lógico de una consulta y `WHERE` vs `HAVING`; autocorregir. 10′ registro.
**Enfoque:** escribir SQL a mano con corrección sintáctica y entender qué fila entra en cada cláusula.
**Qué se espera de mí:** 12 consultas correctas; explicar `COUNT(*)` vs `COUNT(columna)`, `WHERE` vs `HAVING` y por qué se ordena al final.
**Qué leer:** `[M3]` sección SQL; `[BD] modulos/Módulo 3 - Lecturas 1 y 2`; `[BD] RES M3 Y M4 - BD1 - Resumen del Lenguaje SQL y sus Características.pdf` (parte SELECT); opcional `[OTROS]/03_Base_de_Datos/UP_Bases_de_Datos/Módulo08/Lenguaje SQL.pdf`.
**Video opcional (máx. 15′):** [EN] Data with Baraa, “SQL Tutorial for Beginners” (https://www.youtube.com/watch?v=NTgejLheGeU, por tramos: SELECT/WHERE/GROUP BY/HAVING) o [ES] DataBoosters, “Curso de SQL Desde Cero 2026” (https://www.youtube.com/watch?v=bKtKHA-HbY4); curso base: [ES] TodoCode (https://www.youtube.com/watch?v=8N4M994IDt8) o [EN] freeCodeCamp (https://www.youtube.com/watch?v=HXV3zeQKqGY).
**Qué ejercicios hacer:** 12 consultas sobre el caso; 6 predicciones de resultados; 4 consultas con error para corregir; `[OTROS]/03_Base_de_Datos/UTN_Base_de_Datos_TPs/4) SQL/Practica2 SQL.sql` (seleccionar las de SELECT/WHERE/ORDER BY).

### DÍA 14 — SQL II: JOINs, subconsultas y NULL
**Qué hacer (150′):** 15′ recall (`GROUP BY`/`HAVING`/`ORDER BY` + error D-3). 35′ estudiar `INNER JOIN`, `LEFT JOIN`, self-join, varios joins; subconsultas escalares, `IN`, `EXISTS`, correlacionadas; `UNION`; efectos de `NULL` (`NOT IN`, `!=`). 10′ pausa. 55′ práctica: 10 consultas con JOIN/subconsultas (incidentes con ubicación del dispositivo; dispositivos sin incidentes con `LEFT JOIN ... IS NULL` y `NOT EXISTS`; operadores con cantidad de incidentes; un self-join; comparar `IN` vs `EXISTS`). 25′ Feynman: “INNER vs LEFT”, “JOIN vs subconsulta”, “cómo rompe NULL”; corregir. 10′ registro.
**Enfoque:** combinar tablas sin duplicar ni perder filas; justificar la forma elegida.
**Qué se espera de mí:** 10 consultas correctas; explicar en qué caso usar LEFT JOIN y en cuál EXISTS; predecir resultados con NULL.
**Qué leer:** `[BD] RES M3 Y M4...pdf` (parte SQL completa); `[OTROS]/03_Base_de_Datos/UP_Bases_de_Datos/Módulo09/Consultas y subconsultas.pdf`; `[BD] modulos/Módulo 3 - Lectura 1` como repaso.
**Video opcional (máx. 15′):** [EN] Data with Baraa, “SQL Subquery (Visually Explained)” (https://www.youtube.com/watch?v=tvBp81WVrCA, por tramos) o [EN] techTFQ, “SQL JOINS Tutorial - Part 1” (https://www.youtube.com/watch?v=0OQJDd3QqQM); [ES] Píldoras Informáticas, Curso SQL (videos 7–11) (https://www.youtube.com/playlist?list=PLU8oAlHdN5Bmx-LChV4K3MbHrpZKefNwn).
**Qué ejercicios hacer:** 10 consultas del caso; `[OTROS]/03_Base_de_Datos/UP_Bases_de_Datos/Módulo09/TPMódulo9` (seleccionadas); 6 predicciones; 4 consultas para corregir.

### DÍA 15 — SQL III: DDL, DML, constraints y transacciones
**Qué hacer (150′):** 15′ recall (JOINs/subconsultas). 35′ estudiar `CREATE TABLE` (tipos, `INT`, `VARCHAR`, `DATE`, `TIMESTAMP`, `DECIMAL`), PK, FK, `NOT NULL`, `UNIQUE`, `CHECK`, `DEFAULT`, `AUTO_INCREMENT`; `ALTER TABLE`, `DROP`, `TRUNCATE`; `INSERT`, `UPDATE`, `DELETE`; transacciones (ACID, `COMMIT`, `ROLLBACK`, `SAVEPOINT`); DCL (`GRANT`, `REVOKE`); concepto de índice. 10′ pausa. 55′ práctica: crear el script DDL completo del caso (4–5 tablas con FKs); escribir 10 DML; plantear 1 transacción; corregir 5 `CREATE` con errores; escribir 4 `GRANT`/`REVOKE`. 25′ Feynman: ACID y `DELETE` vs `TRUNCATE` vs `DROP`; corregir. 10′ registro.
**Enfoque:** distinguir estructura (DDL) de datos (DML) y control (DCL/TCL); escribir DDL válido.
**Qué se espera de mí:** script DDL del caso correcto; 10 sentencias DML; explicar ACID y diferencias entre las tres “eliminaciones”.
**Qué leer:** `[M3]` sección SQL (DDL/DML); `[BD] modulos/Módulo 3 - Lecturas 2, 3 y 4`; `[OTROS]/03_Base_de_Datos/UP_Bases_de_Datos/Módulo11 y Módulo12` (Definición de datos / DDL).
**Video opcional (máx. 15′):** [EN] Hussein Nasser, “ACID Transactions (Explained by Example)” (https://www.youtube.com/watch?v=pomxJOFVcQs, por tramos) o [ES] INFORMATICONFIG, “BEGIN TRANSACTION, COMMIT - ROLLBACK” (https://www.youtube.com/watch?v=m-VztZYm1jE); DCL: [EN] Neso Academy (https://www.youtube.com/watch?v=QBN8H9CfYzs) o [ES] Códigos de Programación MR (https://www.youtube.com/watch?v=rhBi2T9c_5U).
**Qué ejercicios hacer:** DDL completo del caso; 10 DML; 5 correcciones de DDL; 10 preguntas conceptuales (ACID, PK/FK, índices).

### DÍA 16 — SQL procedimental: procedimientos, funciones y triggers
**Qué hacer (150′):** 15′ recall (DDL/DML/transacciones). 40′ estudiar extensiones procedimentales: bloques, variables, control de flujo, cursores, excepciones; procedimientos y funciones (parámetros, `CALL`), triggers (`BEFORE`/`AFTER`, `INSERT`/`UPDATE`/`DELETE`, `OLD`/`NEW`); diferencia SQL declarativo vs procedimental. 10′ pausa. 50′ práctica: escribir 1 procedimiento (registrar incidente), 1 función (contar incidentes de un dispositivo) y 2 triggers (auditar cambio de estado; validar stock) en sintaxis MySQL; comparar con PL/SQL solo conceptualmente. 25′ Feynman: “¿qué es un trigger y cuándo es peligroso?”, “procedimiento vs función”; corregir. 10′ registro.
**Enfoque:** conceptos y estructuras básicas; sintaxis Siglo (MySQL), no perder tiempo en Oracle.
**Qué se espera de mí:** escribir un procedure, una function y dos triggers simples; explicar para qué sirven y un riesgo de los triggers.
**Qué leer:** `[M3]` sección SQL procedimental; `[BD] modulos/Módulo 4 - Lecturas 1 a 4`; opcional `[OTROS]/03_Base_de_Datos/UP_Laboratorio_II_PLSQL/02 a 05` (solo conceptos generales: bloque, cursor, excepción, procedimientos).
**Video opcional (máx. 15′):** [EN] Alex The Analyst, “Stored Procedures in MySQL” (https://www.youtube.com/watch?v=7vnxpcqmqNQ) y “Triggers and Events in MySQL” (https://www.youtube.com/watch?v=QMUZ5HfWMRc) o [ES] Códigos de Programación MR, “Vistas, Procedimientos Almacenados y Triggers” (https://www.youtube.com/watch?v=peFOijUfGO4); [ES] DiscoDurodeRoer, “CURSO PL/SQL COMPLETO” (https://www.youtube.com/watch?v=FK2Plmsnfc0).
**Qué ejercicios hacer:** 1 procedure + 1 function + 2 triggers para el caso; 8 preguntas conceptuales; 3 correcciones de sintaxis; comparar declarativo vs procedimental.

### DÍA 17 — Mini-simulacro de Base de Datos
**Qué hacer (150′):** 15′ recall total del bloque (normalización, DER→tablas, SQL, ACID, trigger) en hoja en blanco. 10′ pausa. 60′ mini-simulacro cronometrado con un caso nuevo (por ejemplo `Donaciones` de `[GUIA]` o `Control de Stock`): DER con PK/FK, DDL, 8 consultas (SELECT, JOIN, GROUP BY/HAVING, subconsulta, INSERT/UPDATE/DELETE) y 1 trigger o procedure. 35′ autocorregir con `[GUIA]`/resolución; defender oralmente 5 decisiones (PK/FK, normalización, JOIN, trigger). 20′ registro + 5 puntos débiles.
**Enfoque:** integrar todo el módulo bajo tiempo y justificar decisiones.
**Qué se espera de mí:** resolver el caso en 60 min y defenderlo; puerta de BD superada.
**Qué leer:** `[GUIA]` secciones DER de Ejercicios 2 y 3; `[BD] reguntas y Respuestas de Base de Datos I: Guía de Estudio.pdf` (preguntas seleccionadas); `[BD] parcial2/final.pdf` (formato).
**Qué ejercicios hacer:** mini-simulacro; `[OTROS]/03_Base_de_Datos/UP_Bases_de_Datos/ModeloFinalBD2022dicResuelto.pdf` (hacerlo antes de mirar la solución); rehacer los errores del bloque.

---

## BLOQUE 3 — Análisis y Diseño (Días 18–25)

### DÍA 18 — PUD, metodologías, UML y requisitos RF/RNF
**Qué hacer (150′):** 15′ recall diagnóstico (¿qué es RF? ¿qué es RNF? ¿etapas del PUD?). 40′ estudiar: PUD (iterativo e incremental, dirigido por casos de uso, centrado en arquitectura; fases Inicio/Elaboración/Construcción/Transición; fase ≠ iteración), modelos de proceso (cascada, incremental, espiral, ágiles), vistas UML, requisitos funcionales y no funcionales, condiciones de un buen requisito y clasificación de RNF (producto, organización, externos). 10′ pausa. 50′ práctica: caso `Control de Stock` o `Ciudad Inteligente`: escribir 6 RF + 6 RNF verificables; clasificar 10 enunciados RF/RNF; reescribir 3 requisitos vagos. 25′ Feynman: explicar PUD en 60 s y por qué un RNF debe ser medible; corregir con `[GUIA]` Ejercicio 1. 10′ registro.
**Enfoque:** vocabulario de cátedra y requisitos verificables; base de todo el escrito.
**Qué se espera de mí:** 6 RF y 6 RNF defendibles; distinguir RF/RNF sin memorizar ejemplos; explicar PUD, fases y flujos.
**Qué leer:** `[M1]` guía aplicada (PUD y Requisitos); `[ADS] parcial1/Módulo 1 - Lecturas 1 y 2` y `Módulo 2 - Lectura 1`; `[GUIA]` “Conceptos básicos” y RF/RNF del Ejercicio 1.
**Video opcional (máx. 15′):** [ES] segundo galdames, “¿Qué Es El Proceso Unificado?” (https://www.youtube.com/watch?v=RvE4ezF1LZ4) o [EN] Daniel Smidstrup, “What is Unified Process?” (https://www.youtube.com/watch?v=pFvaZgb2zRQ); para RF/RNF: [EN] SECourses Lecture 4 (https://www.youtube.com/watch?v=5cAxXUfb-KY, por tramos) o [ES] SENA “Análisis y especificación de requisitos” (https://www.youtube.com/watch?v=mzkk9_hRTv0).
**Qué ejercicios hacer:** 6 RF + 6 RNF para dos casos distintos; 10 clasificaciones; 3 requisitos vagos corregidos; 5 preguntas de PUD.

### DÍA 19 — Actores, casos de uso, include/extend/generalización
**Qué hacer (150′):** 15′ recall (RF/RNF + error D-3). 35′ estudiar actor (rol, no persona; primario/secundario), caso de uso (meta con verbo+objeto), límite del sistema, asociación actor-CU, `include` (obligatorio; flecha al incluido), `extend` (opcional/condicional; flecha al base), generalización; regla de no asociar actores directo al login incluido. 10′ pausa. 55′ práctica: armar el diagrama de CU de `Ciudad Inteligente` o `Control de Stock`: 8–12 CU, 3–4 actores, 3 `include` y 2 `extend`, justificando cada flecha; comparar con `[GUIA]` y leer la fe de erratas. 25′ Feynman: explicar cada flecha y por qué include vs extend; corregir. 10′ registro.
**Enfoque:** justificar relaciones; el error más común del escrito está acá.
**Qué se espera de mí:** diagrama de CU correcto con `«include»`/`«extend»` en singular y defendido; no asociar actores a CUs incluidos.
**Qué leer:** `[M1]` guía aplicada “Casos de uso y UML”; `[ADS] parcial1/Módulo 2 - Lecturas 2 y 3`; `[GUIA]` sección “Fe de erratas” de casos de uso.
**Video opcional (máx. 20′):** [EN] Lucid Software, “UML use case diagrams: Everything you need to know” (https://www.youtube.com/watch?v=4emxjxonNRI) o [ES] Píldoras Informáticas, “Curso UML. Diagrama de casos de Uso II. Relaciones. Vídeo 6” (https://www.youtube.com/watch?v=LaxoNWESum8).
**Qué ejercicios hacer:** 2 diagramas de CU (guía Ejercicio 1 y stock); 2 ejercicios de `[EJ]/UNLP_Ingenieria_de_Software_1/Prácticas/IS1-Practica-3-CU.pdf`; 5 justificaciones orales de flechas.

### DÍA 20 — Modelo de dominio y diagrama de clases
**Qué hacer (150′):** 15′ recall (actores/CU). 35′ estudiar clases de análisis (frontera/control/entidad), atributos, métodos, visibilidad (`-` privado, `+` público), asociación, agregación, composición (parte no existe sin todo), herencia, multiplicidades (`0..1`, `1`, `0..*`, `1..*`), derivación desde sustantivos y CU; trazabilidad RF→CU→clases. 10′ pausa. 55′ práctica: diagrama de clases del caso (`Dispositivo`, `SensorClima`, `Semaforo`, `Incidente`, `Operador`, `Zona`, `Alerta`/`Evidencia`) con atributos, métodos, visibilidad, multiplicidades y relaciones; comparar con `[GUIA]` (ojo Evidencia y `0..*`). 25′ Feynman: justificar composición vs asociación y cada multiplicidad; corregir. 10′ registro.
**Enfoque:** diagrama de clases coherente con los requisitos; no inventar atributos ni omitir los exigidos.
**Qué se espera de mí:** diagrama de clases defendible con multiplicidades, relaciones y trazabilidad con los RF; explicar dónde va cada método y por qué.
**Qué leer:** `[M1]` guía aplicada “Modelo de dominio” y “Clases de análisis”; `[ADS] parcial2/Módulo 3 - Lecturas 1 y 2`; `[GUIA]` diagramas de clases y fe de erratas.
**Video opcional (máx. 20′):** [EN] Lucid Software, “UML class diagrams” (https://www.youtube.com/watch?v=6XrL5jXmTwM) o [ES] Píldoras Informáticas, “Curso UML. Diagrama de clases I y II” (https://www.youtube.com/watch?v=r75NwLxR_iU y https://www.youtube.com/watch?v=rWgQxHdunsw); clases de análisis: [ES] Cristian Valle, “Tipos de clases: Interfaz, Entidad y Control” (https://www.youtube.com/watch?v=4d_fquQ9V2M).
**Qué ejercicios hacer:** diagrama de clases del caso; corregir 5 relaciones mal planteadas; modelar clases de 1 caso de `[EJ]/UTN_Diseno_de_Sistemas/Casos_de_clase/Material_2025/` (ej.: Gestión Biblioteca).

### DÍA 21 — Análisis vs diseño, secuencia, arquitectura y pruebas
**Qué hacer (150′):** 15′ recall (diagrama de clases + error D-3). 40′ estudiar análisis vs diseño; diagrama de secuencia (líneas de vida, mensajes, fragmentos `alt`/`loop`), estados (básico); acoplamiento y cohesión (alta cohesión, bajo acoplamiento); arquitectura (capas, componentes, despliegue); PUD implementación y pruebas (unitarias, integración, sistema, caja negra/blanca, regresión). 10′ pausa. 50′ práctica: dibujar un diagrama de secuencia para “Reportar incidente” o “Activar dispositivo”; escribir qué es componente/despliegue; responder 12 preguntas cortas de arquitectura/pruebas. 25′ Feynman: explicar análisis vs diseño y acoplamiento/cohesión con ejemplo; corregir. 10′ registro.
**Enfoque:** completar los artefactos del PUD que pueden aparecer en el oral o en preguntas conceptuales.
**Qué se espera de mí:** diagrama de secuencia básico; explicar acoplamiento/cohesión, arquitectura en capas, tipos de prueba y diferencia análisis/diseño.
**Qué leer:** `[M1]` guía aplicada (secciones de análisis, diseño, arquitectura y pruebas); `[ADS] parcial2/Módulo 3 - Lecturas 3 y 4` y `Módulo 4 - Lecturas 1 a 4` (hojear, foco en definiciones); `[ADS] parcial2/resumen ... módulo 4` o `ResumenParcial2.pdf`.
**Video opcional (máx. 20′):** [EN] Lucid, “How to Make a UML Sequence Diagram” (https://www.youtube.com/watch?v=pCK6prSq8aw) o [ES] Píldoras, “Diagramas de secuencia I. Vídeo 38” (https://www.youtube.com/watch?v=fBe9aMMYHs4); arquitectura: [ES] hdeleon.net (https://www.youtube.com/watch?v=CWcfNuO696M) o [EN] Amigoscode (https://www.youtube.com/watch?v=xJC7ItRoEbw); pruebas: [EN] Great Learning (https://www.youtube.com/watch?v=G4CeR6J1-4k, por capítulos).
**Qué ejercicios hacer:** 1 diagrama de secuencia; 12 preguntas cortas (arquitectura/pruebas/PUD); 3 ejemplos de acoplamiento/cohesión; leer `[ADS] parcial2/final.pdf` y responder sin mirar.

### DÍA 22 — Caso integrador 1 (con resolución): Control de asistencia
**Qué hacer (150′):** 15′ recall (PUD, CU, clases). 55′ resolver a mano y cronometrado el caso `control de asistencia` de `[EJ]/UP_Analisis_de_Sistemas/Parcial 2/control de asistencia.jpeg`: 3 RF + 3 RNF, diagrama de CU, diagrama de clases, DER; recién después comparar con `control asistencia resolución/Resolución.pdf`. 10′ pausa. 40′ corrección dirigida: marcar diferencias y explicar por qué la resolución decide así; ajustar tu modelo. 20′ Feynman/oral: defender tus decisiones y las correcciones; 10′ registro.
**Enfoque:** comparar tu producción con una resolución externa; entender criterios, no copiar.
**Qué se espera de mí:** 4 artefactos completos; lista de diferencias con la resolución; explicar cada diferencia.
**Qué leer:** primero el enunciado; después la resolución. Repasar `[M1]` y fe de erratas `[GUIA]` solo donde falles.
**Qué ejercicios hacer:** caso cronometrado de 55 min; autocorrección; rehacer las partes flojas sin mirar.

### DÍA 23 — Caso integrador 2 (sin resolución): servicio de electricidad
**Qué hacer (150′):** 15′ recall: errores del caso anterior. 60′ resolver a mano `[EJ]/UP_Analisis_de_Sistemas/Parcial 2/servicio electricidad.jpeg` (no tiene solución): RF/RNF, CU, clases, DER; usar la checklist de calidad al terminar. 10′ pausa. 40′ autocorrección con la checklist y la fe de erratas de `[GUIA]`; comparar tu estructura con una resolución de UTN (solo estructura). 15′ oral: defender 3 decisiones; 10′ registro.
**Enfoque:** producir sin solución cercana; medir tu autonomía y velocidad.
**Qué se espera de mí:** resolver un caso nuevo en 60 min; detectar tus propios errores con la checklist; explicar decisiones.
**Qué leer:** `[GUIA]` fe de erratas y “Conceptos básicos”; `[M1]` solo las secciones donde dudes.
**Qué ejercicios hacer:** caso `servicio electricidad` cronometrado; checklist de autocorrección; 5 preguntas orales de repaso.

### DÍA 24 — Caso integrador 3 (autónomo): Gestión de Biblioteca + oral
**Qué hacer (150′):** 15′ recall (errores D-3). 60′ resolver `[EJ]/UTN_Diseno_de_Sistemas/Casos_de_clase/Material_2025/Gestión Biblioteca S33.pdf` o `Gestión de pedidos S31.pdf`: RF/RNF, CU, clases, DER; comparar luego con lo que puedas de resoluciones. 10′ pausa. 35′ responder 10 preguntas típicas de oral de `[NOTAS]` (“¿Qué toman?”) mirando solo si te trabás; corregir. 20′ Feynman: explicar tu modelo como si fuera para un compañero; 10′ registro.
**Enfoque:** velocidad + defensa oral; ya deberías resolver sin ayuda.
**Qué se espera de mí:** caso completo en 60 min; respuestas orales de 30–90 s; errores recurrentes identificados.
**Qué leer:** `[NOTAS]` “¿Qué toman?” y casos; `[ADS]` definiciones puntuales.
**Qué ejercicios hacer:** caso Biblioteca/Pedidos; 10 preguntas orales; rehacer 3 ejercicios flojos.

### DÍA 25 — Integración total de los 3 bloques + mini-simulacro
**Qué hacer (150′):** 15′ recall mapa general (Java/POO, BD, Análisis). 60′ mini-simulacro integrador con un caso (por ejemplo `Ciudad Inteligente` de `[NOTAS]` o `Sistema de ventas` de `[GUIA]`): 3 RF + 3 RNF, CU, diagrama de clases, DER con PK/FK, 5 consultas SQL y una clase Java (abstracta + subclase). 10′ pausa. 40′ autocorregir con `[GUIA]`/resoluciones y anotar errores de trazabilidad (RF→CU→clase→tabla→SQL). 15′ oral: presentar el caso en 3 min como en el EFIP; 10′ registro y lista de 5 puntos débiles.
**Enfoque:** interleaving y trazabilidad; simular el examen antes de pasar a redes.
**Qué se espera de mí:** un caso integrado en 60 min con las 5 vistas coherentes; defenderlo oralmente; puerta de modelado/BD/Java superada.
**Qué leer:** `[GUIA]` fe de erratas y Ejercicios 2–3; `[M2]` y `[M3]` solo como consulta.
**Qué ejercicios hacer:** mini-simulacro integrador; rehacer los puntos fallados; 1 respuesta oral grabada de 3 min.

---

## BLOQUE 4 — Comunicaciones, SO y Simulacros (Días 26–31)

### DÍA 26 — Comunicaciones I: OSI/TCP-IP, dispositivos y transmisión
**Qué hacer (150′):** 15′ recall (capas OSI si las viste alguna vez; si no, diagnóstico en blanco). 40′ estudiar OSI (7 capas), TCP/IP (4), encapsulación y unidades (bit/trama/paquete/segmento), dispositivos (hub, switch, router, AP, firewall, módem, gateway), topologías, medios, señales analógicas/digitales, ancho de banda/latencia/ruido/atenuación, multiplexación. 10′ pausa. 50′ práctica: dibujar una red chica y ubicar cada dispositivo y capa; tabla protocolo↔capa (HTTP, DNS, TLS, TCP, UDP, IP, ICMP, Ethernet, 802.11); 20 preguntas de `[OTROS]/04_Comunicaciones/UP_Introduccion_a_las_Comunicaciones/Resolución de parciales/Preguntas de parciales con respuestas actualizado.pdf` (seleccionadas). 25′ Feynman: “camino de un dato del sensor al servidor”, switch vs router; corregir. 10′ registro.
**Enfoque:** capas, dispositivos y función; vocabulario para el diagrama de red.
**Qué se espera de mí:** ubicar dispositivos y capas; explicar encapsulación; responder 20 preguntas básicas.
**Qué leer:** `[M4]` guía aplicada “OSI, TCP/IP y encapsulación”; `[COM] parcial1/Módulo 1 - Lecturas 1 a 4`; `[COM] parcial1/Módulo 2 - Lecturas 1 a 3` (conceptos de señales/medios); `[COM] parcial1/Resumen-Parcial1.pdf` si necesitás.
**Video opcional (máx. 15′):** [EN] Jim Kurose, “Layering, encapsulation” (https://www.youtube.com/watch?v=IZ_PnVXtMeY) o [ES] NASeros, “Modelo de capas OSI y TCP/IP” (https://www.youtube.com/watch?v=iNh-62Mf0O4); dispositivos: [EN] PowerCert “Hub, Switch & Router” (https://www.youtube.com/watch?v=1z0ULvg_pW8) o [ES] UPV “Dispositivos de red” (https://www.youtube.com/watch?v=aXbPixxVxEg). Curso base: [EN] PowerCert Network+ (https://www.youtube.com/watch?v=CY4hn70K3r8).
**Qué ejercicios hacer:** diagrama de red chico; tabla capas/dispositivos/protocolos; 20 preguntas de repaso; 5 preguntas de “qué dispositivo actúa”.

### DÍA 27 — Comunicaciones II: IPv4, subredes, VLAN, routing y TCP/UDP
**Qué hacer (150′):** 15′ recall (capas/devices). 35′ estudiar IPv4 (32 bits, clases A–E, privadas 10/8, 172.16/12, 192.168/16), máscara/CIDR, red y broadcast, hosts usables (`2^h − 2`), gateway, AND bit a bit; VLAN (segmentación lógica, 802.1Q, 12 bits → VLAN 1–4094, access vs trunk, router-on-a-stick); DHCP/DNS/NAT; TCP vs UDP, puertos, handshake, control de flujo/congestión; enrutamiento (estático, RIP/OSPF/BGP). 10′ pausa. 60′ práctica: 20 ejercicios de subnetting (red, broadcast, primer/último host, cantidad de hosts/subredes; diseñar 3 VLAN para 50/20/10 hosts); después hacer `[OTROS]/04_Comunicaciones/UP_Introduccion_a_las_Comunicaciones/10 - Protocolos de enrutamiento II/Ejercicios para resolver de VLSM y CIDR.pdf` y comparar con `.../10 - Protocolos de enrutamiento II/Apunte_ Ejercicios VLSM y CIDR resueltos.pdf`; tabla VLAN del caso. 20′ Feynman: “¿por qué /26 da 62 hosts?”, “¿dónde se definen las VLAN?”, “¿local o gateway?”; corregir. 10′ registro.
**Enfoque:** subnetting a mano y justificación de segmentación; es la parte más “calculable” de Comunicaciones.
**Qué se espera de mí:** resolver 20 ejercicios de subredes sin ayuda; asignar direccionamiento a 2–3 VLAN; explicar TCP vs UDP y router vs switch.
**Qué leer:** `[M4]` guía aplicada “IP, máscara, rutas y servicios” y “Segmentación y seguridad”; `[GUIA]` sección de red + tablas de subnetting; `[COM] parcial1/Módulo 1 - Lecturas 1 a 4` (repaso); opcional `[OTROS]/04_Comunicaciones/UP_Introduccion_a_las_Comunicaciones/08 - Capa de red de ethernet - Direccionamiento IP/0109_PPT_DireccionamientoIP_202Q_v1-0.pdf` y `.../08 - .../Ejercicios para resolver direccionamiento IP.pdf`.
**Video opcional (máx. 15′):** subnetting: [EN] Practical Networking “Subnetting Mastery” (https://www.youtube.com/playlist?list=PLIFyRwBY_4bQUE4IB5c4VPRyDoLgOdExE) o [ES] AulaClic “Subredes y máscaras” (https://www.youtube.com/watch?v=nRjIwd9YAL8); VLAN: [EN] Professor Messer “VLANs and Trunking” (https://www.youtube.com/watch?v=ATbzbST_OIw) o [ES] AulaClic “VLANs” (https://www.youtube.com/watch?v=EID4JyA9ewc); TCP/UDP: [EN] PowerCert (https://www.youtube.com/watch?v=uwoD5YsGACg) o [ES] AulaClic “Protocolo TCP” (https://www.youtube.com/watch?v=0MlNpTgO97c).
**Qué ejercicios hacer:** 20 ejercicios de subnetting (`Ejercicios para resolver direccionamiento IP.pdf` + `Ejercicios para resolver de VLSM y CIDR.pdf`); 1 diseño VLAN con tabla de direccionamiento; 10 preguntas cortas.

### DÍA 28 — Comunicaciones III: capa 2, WAN/MPLS, congestión + diagrama de red + quiz
**Qué hacer (150′):** 15′ recall (5 drills de subnetting + VLAN). 35′ estudiar capa de enlace (tramas, MAC, ARP, Ethernet, CSMA/CD, subcapas LLC/MAC, detección de errores, IEEE 802.X), WAN, MPLS (etiquetas, FEC), control de congestión, redes móviles (idea general); y repasar la teoría del `[M4]` (señales, medios, dispositivos). 10′ pausa. 55′ práctica: dibujar el diagrama de red completo para un caso (Internet → firewall → router → switch → VLAN 10 servidores / VLAN 20 puestos / VLAN IoT, AP, VPN), tabla IP/gateway, y justificar cada equipo; hacer 25 preguntas del banco de `UP_Introduccion.../Resolución de parciales/`. 25′ Feynman: defender el diagrama (por qué firewall afuera, por qué trunk, por qué VLAN) y corregir el quiz. 10′ registro.
**Enfoque:** integrar teoría y diagrama; dejar el diagrama de red listo para el examen.
**Qué se espera de mí:** diagrama de red completo con IPs y justificación; 25 preguntas de quiz; explicar MPLS/congestión/capa 2 a nivel conceptual.
**Qué leer:** `[M4]` guía aplicada y sección de conceptos; `[COM] parcial2/Módulo 3 - Lecturas 1 a 4` y `Módulo 4 - Lecturas 1 a 4` (hojear con foco en definiciones); `[COM] parcial2/resumen-parcial-2-comunicacion-de-datos.pdf` y `resumen-ampliado...pdf`; `[GUIA]` diagrama de red.
**Video opcional (máx. 15′):** capa de enlace: [ES] AulaClic “Funciones de la capa de enlace” (https://www.youtube.com/watch?v=y3A9QBJBbCM); routing/MPLS: [EN] Practical Networking (https://www.youtube.com/watch?v=KjNYEzEBRD8) y CBT Nuggets MPLS (https://www.youtube.com/watch?v=huKkCK8AJ7I); [ES] AulaClic OSPF (https://www.youtube.com/watch?v=KB18rUEGFIo).
**Qué ejercicios hacer:** diagrama de red del caso + tabla IP; 25 preguntas de quiz; 1 explicación oral de 2 min del diagrama; corregir con `[GUIA]` fe de erratas.

### DÍA 29 — SO de contingencia + repaso de red
**Qué hacer (150′):** 15′ recall (diagrama de red + error D-3). 75′ estudiar y resolver SO: leer `[SO]/03 - Planificación.../Apunte...` y hacer los ejercicios `FCFS`, `SJF`, `ROUND ROBIN` (y si alcanza `SRTF`) con diagrama de Gantt y promedio de espera; leer `06 - Administración de memoria central...Revisión final.pdf` y `07 - Memoria virtual...Revisión final.pdf`: paginación, segmentación, memoria virtual, fallo de página, reemplazo, swapping, thrashing; `09 - Administración de archivos...`: NTFS/FAT, concepto de archivo; proceso vs hilo. 10′ pausa. 35′ práctica: 10 preguntas conceptuales (proceso/hilo, Round Robin, paginación vs segmentación, swapping, thrashing, NTFS). 20′ Feynman: explicar memoria virtual con analogía y Round Robin con quantum; corregir. 10′ registro.
**Enfoque:** contingencia del oral: kit mínimo, no el curso completo de SO.
**Qué se espera de mí:** resolver 2–3 ejercicios de planificación; definir paginación, segmentación, memoria virtual, swapping, thrashing, NTFS y Round Robin; distinguir proceso vs hilo.
**Qué leer:** `[SO]` apuntes/revisiones finales de planificación (03), memoria central (06), memoria virtual (07) y archivos (09); `[NOTAS]` sección de SO como repaso.
**Video opcional (máx. 20′):** planificación: [ES] FNE Profesor “Planificación de procesos de la CPU” (https://www.youtube.com/watch?v=SJ4SnE9Mc58) o [EN] Neso Academy Operating System (https://www.youtube.com/playlist?list=PLBlnK6fEyqRiVhbXDGLXDk_OQAeuVcp2O); memoria virtual: [EN] Casey Cole playlist (https://www.youtube.com/playlist?list=PLWCT05ePsnGww5psXWHRLG7p30eKKt1Pd) o [ES] Asimov Code (https://www.youtube.com/watch?v=nAeBtmH_pfM); archivos: [EN] PowerCert FAT32/exFAT/NTFS (https://www.youtube.com/watch?v=bYjQakUxeVY) o [ES] UPV FAT (https://www.youtube.com/watch?v=GaKwFW_n7GM).
**Qué ejercicios hacer:** `Ejercicio Planificación FCFS.pdf`, `SJF`, `ROUND ROBIN` (y `SRTF` si queda tiempo); 10 preguntas conceptuales de `[SO]`; redibujar el diagrama de red de memoria en 10 min.

### DÍA 30 — Simulacro completo 1 (cronometrado) + corrección
**Qué hacer (150′):** 10′ elegir un caso no visto (por ejemplo `[EJ]/UP_Analisis_de_Sistemas/Parcial 2/servicio electricidad.jpeg` si no lo usaste, `Gestión de pedidos S31`, o un caso inventado tipo “Sistema de turnos médicos”); leer y planificar. 65′ producción escrita individual: 3 RF + 3 RNF, diagrama de CU, diagrama de clases, DER + 5 SQL, fragmento/ clase Java, diagrama de red + una pregunta de subnetting. 20′ oral (grabar o en voz alta): defender decisiones y responder 6 preguntas del banco. 40′ autocorrección con rúbrica (exactitud 40 / diagramas 25 / justificación 20 / oral 15): corregir con `[GUIA]`, `[M1]–[M4]` y registro; 15′ anotar los 3 huecos más graves.
**Enfoque:** examen real: tiempo, producción completa, oral y autoevaluación.
**Qué se espera de mí:** entregar el simulacro completo en 65 min; puntuarte con la rúbrica (objetivo ≥70 y ninguna área crítica <50 %); lista de 3 huecos.
**Qué leer:** nada nuevo; `[GUIA]` fe de erratas y tu registro de errores.
**Qué ejercicios hacer:** simulacro completo; rehacer los 3 puntos más flojos; 6 preguntas orales grabadas.

### DÍA 31 — Simulacro 2 focalizado + repaso final y logística
**Qué hacer (150′):** 10′ recall final: mapa de los 4 módulos en una hoja (definiciones clave, fórmulas, reglas). 50′ re-práctica dirigida: resolver el artefacto más flojo del Día 30 (por ejemplo un CU con include/extend, o un DER+SQL, o subnetting) y un mini-simulacro del módulo con mayor debilidad. 30′ oral rápido: 20 preguntas tipo oral de `[NOTAS]`, `[GUIA]` fe de erratas y bancos de preguntas, en 30–60 s cada una, estilo Feynman. 40′ repaso liviano: 1 hoja por módulo (RF/RNF, include/extend, multiplicidades, normalización, SQL, subnetting, SO). 20′ logística: confirmar hora/lugar/documentos, revisar errores, dormir; no incorporar temas nuevos.
**Enfoque:** consolidar y llegar descansado; cerrar brechas, no abrir frentes.
**Qué se espera de mí:** mapa de 1 página por módulo; 20 respuestas orales fluidas; los 3 huecos del Día 30 cerrados; plan de examen listo.
**Qué leer:** tus hojas de 1 página + registro de errores + `[GUIA]` fe de erratas; nada nuevo.
**Qué ejercicios hacer:** re-práctica del punto más flojo; 20 preguntas orales; 1 mini-simulacro del módulo débil; repaso de fórmulas.

---

## Puertas de avance (si no la pasás, no avances: usá un día del colchón)

- **Día 9 — Java/POO/Algoritmos:** escribir una clase con herencia y abstracta, explicar abstracta vs interfaz, pila vs cola, lista vs arreglo, complejidad de Quick/Merge y trazar un ordenamiento.
- **Día 17 — Base de Datos:** normalizar una tabla, DER→tablas con PK/FK, escribir 6 consultas (SELECT, JOIN, GROUP BY/HAVING, subconsulta), explicar ACID y un trigger.
- **Día 25 — Análisis y Diseño + integración:** resolver RF/RNF + CU + clases + DER + 5 SQL + clase Java en 60 min y defenderlo.
- **Día 28 — Comunicaciones:** diagrama de red completo + 18/20 de subnetting + explicar VLAN/trunk/firewall/TCP-UDP.
- **Día 30 — Simulacro:** ≥70/100 con ninguna de las cuatro áreas críticas por debajo del 50 %.

## Los 15 días restantes (hasta el día 46)

- Días 32–36: colchón para días caídos y repetición espaciada de errores (3 días máx.).
- Días 37–41: 2 simulacros más con casos nuevos y corrección dirigida.
- Días 42–45: repaso de hojas de 1 página, oral con preguntas de `[NOTAS]`, descanso.
- Día 46: examen. Último repaso: tarjetas y fórmulas; nada nuevo.
