# EFIP I — Biblioteca y plan de estudio

**Licenciatura en Informática · Universidad Siglo 21**

Material completo para preparar el **Examen Final Integrador Presencial (EFIP I)**: biblioteca de teoría, plan de 31 días, material oficial, ejercicios y proyecto Java.

---

## Empezá por acá (3 pasos)

1. **Leé el plan:** [`00_Plan_31_Dias/ROADMAP_31_DIAS.md`](00_Plan_31_Dias/ROADMAP_31_DIAS.md). Arrancá por el **Día 1** y seguí en orden.
2. **Estudiá la teoría del día:** en [`01_Biblioteca/`](01_Biblioteca/README.md) (4 libros en Markdown + PDF) o en el material que indique cada día.
3. **Practicá y registrá errores:** hacé los ejercicios del día y anotá cada fallo en [`00_Plan_31_Dias/REGISTRO_ERRORES.md`](00_Plan_31_Dias/REGISTRO_ERRORES.md).

> **Regla del EFIP:** se aprueba resolviendo un caso a mano y defendiéndolo. El plan está armado para producir, no para leer pasivamente.

---

## Mapa de carpetas

| Carpeta | Qué es | ¿Cuándo usarla? |
|---|---|---|
| **`00_Plan_31_Dias/`** | Roadmap de 31 días × 2,5 h, videos EN/ES, registro de errores y plantilla Feynman | **Todos los días:** abrí el día que toca |
| **`01_Biblioteca/`** | Los 4 libros de EFIP I (Markdown para Obsidian + PDF) y el método de estudio | Para estudiar la teoría por módulo |
| **`02_Material_Oficial/`** | Programa oficial, guía con 4 ejercicios resueltos, módulos/resúmenes, notas y testimonios | Para definiciones de cátedra y formato del examen |
| **`03_Canon_Siglo21/`** | Lecturas oficiales de las 5 materias | Cuando el plan pide la lectura oficial |
| **`04_Ejercicios/`** | Práctica de otras universidades: Análisis y Diseño, Programación, Base de Datos y Comunicaciones | Para practicar casos y ejercicios |
| **`05_Contingencia_SO/`** | Sistemas Operativos: planificación, memoria virtual, archivos | Solo para el kit de contingencia (Día 29) |
| **`06_Practica_Java/`** | Proyecto Java para compilar y ejecutar tus ejercicios | Días 1–9 y práctica de código |
| **`99_Archivo_Local/`** | Duplicados viejos y material pesado (no se usa para estudiar) | No hace falta abrirla |

---

## La biblioteca: 4 libros (`01_Biblioteca/`)

| Libro | Módulo | Sub-ejes | Capítulos |
|---|---|---|---|
| [`libro-1-programacion/`](01_Biblioteca/libro-1-programacion/00_Inicio_Libro1.md) | 2 — Algoritmos y Desarrollo | 3.1–3.4 y 4.1–4.3 | 20 + anexos |
| [`libro-2-base-de-datos/`](01_Biblioteca/libro-2-base-de-datos/00_Inicio_BD.md) | 3 — Base de Datos | 5.1–5.4 | 25 + anexos |
| [`libro-3-analisis-y-diseno/`](01_Biblioteca/libro-3-analisis-y-diseno/00_Inicio_AD.md) | 1 — Análisis y Diseño | 1.1, 1.2 y 2.1 | 17 + anexos |
| [`libro-4-comunicaciones/`](01_Biblioteca/libro-4-comunicaciones/00_Inicio_CM.md) | 4 — Comunicaciones | 6.1–6.4 | 16 + anexos |

- **Empezá por [`01_Biblioteca/00_Metodo.md`](01_Biblioteca/00_Metodo.md)** (método de estudio y de respuesta oral).
- **En Obsidian:** abrí la carpeta `01_Biblioteca/` como bóveda; los enlaces `[[...]]` funcionan entre los 4 libros.
- **PDF listos:** `01_Biblioteca/pdf/` (los 4 libros + el compendio completo).
- **Markdown en un solo archivo:** `01_Biblioteca/full-md/`.

---

## Ruta de estudio en 31 días

| Días | Bloque | Qué se estudia |
|---|---|---|
| **1–9** | Java + POO + Algoritmos | Clases, encapsulamiento, herencia, abstractas/interfaces, polimorfismo, colecciones, excepciones, archivos, pilas, colas, listas, ordenamientos y Big-O |
| **10–17** | Base de Datos | Modelo relacional, álgebra, DER, normalización, SQL (SELECT, JOIN, GROUP BY, DDL, DML), transacciones y SQL procedimental |
| **18–25** | Análisis y Diseño | PUD, RF/RNF, casos de uso (`include`/`extend`), clases, secuencia, arquitectura, pruebas y casos integradores |
| **26–29** | Comunicaciones + SO | OSI/TCP-IP, dispositivos, IPv4/subnetting, VLAN, routing, TCP/UDP, diagrama de red + kit de SO |
| **30–31** | Simulacros | Simulacro completo cronometrado, corrección y repaso final |

**Cada día (150 min):** 15′ recall activo → 40′ estudio + ficha → 10′ pausa → 50′ práctica cronometrada → 25′ Feynman + autocorrección → 10′ registro de errores.

**Videos:** [`00_Plan_31_Dias/VIDEOS_POR_TEMA.md`](00_Plan_31_Dias/VIDEOS_POR_TEMA.md) (inglés y español, links verificados). Cada día del roadmap trae su "Video opcional".

---

## Archivos clave

- [Plan día por día](00_Plan_31_Dias/ROADMAP_31_DIAS.md)
- [Videos por tema (EN/ES)](00_Plan_31_Dias/VIDEOS_POR_TEMA.md)
- [Registro de errores](00_Plan_31_Dias/REGISTRO_ERRORES.md)
- [Plantilla Feynman](00_Plan_31_Dias/PLANTILLA_FEYNMAN.md)
- [Método de estudio (libro)](01_Biblioteca/00_Metodo.md)
- [Guía oficial con 4 ejercicios resueltos](02_Material_Oficial/EFIP1-guia-y-ejemplos.pdf)
- [Programa oficial del EFIP I](02_Material_Oficial/programa-examen.pdf)
- [Proyecto Java — cómo ejecutar](06_Practica_Java/README.md)

---

## Sobre este repositorio

- Se versionan en GitHub: este `README.md`, `00_Plan_31_Dias/`, `01_Biblioteca/`, `02_Material_Oficial/`, `06_Practica_Java/` (código fuente) y la **selección curada de `04_Ejercicios/`** que usa el roadmap (Análisis y Diseño: UP Parcial 2, finales, UTN Material 2025, finales resueltos, prácticas UNLP; Programación: UP Laboratorio I 01–08, finales UTN de algoritmos; Base de Datos: UP Bases de Datos, UTN normalización y SQL, PL/SQL 02–05; Comunicaciones: UP Introducción a las Comunicaciones).
- Quedan **solo en local** (por tamaño, están en `.gitignore`): `03_Canon_Siglo21/`, `05_Contingencia_SO/`, `99_Archivo_Local/` y el resto de `04_Ejercicios/` no incluido en la selección. Igual se usan desde el plan con sus rutas normales.
- El proyecto de libros original sigue disponible como biblioteca en [`01_Biblioteca/`](01_Biblioteca/README.md).
