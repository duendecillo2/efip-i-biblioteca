# Día 1 — Requisitos funcionales y no funcionales

## Objetivo

Al finalizar este bloque se debe poder:

1. Distinguir RF de RNF por su significado, no por palabras sueltas.
2. Redactar requisitos concretos y verificables.
3. Extraer RF y RNF de una situación problemática.
4. Defender oralmente por qué cada requisito pertenece a una categoría.
5. Transformar posteriormente los RF en casos de uso.

## Cuadro conceptual

```mermaid
flowchart TD
    A[Situación problemática] --> B[Identificar necesidades]
    B --> C{¿Describe una acción o servicio?}
    C -->|Sí| D[Requisito funcional]
    C -->|No| E{¿Impone una cualidad o restricción?}
    E -->|Sí| F[Requisito no funcional]
    D --> G[Actor + acción + objeto + condición]
    F --> H[Atributo de calidad + métrica + umbral + condición]
    G --> I[Actores y casos de uso]
    H --> J[Criterios de calidad y restricciones del sistema]
    I --> K[Verificar que sea correcto, completo, consistente, realista, necesario, verificable y rastreable]
    J --> K
```

## 1. Requisito funcional — RF

Indica **qué debe hacer el sistema**: un servicio, una acción, una respuesta a un evento o una transformación de información.

Responde preguntas como:

- ¿Qué podrá hacer cada actor?
- ¿Qué información registrará, consultará, modificará o eliminará?
- ¿Qué resultado debe generar el sistema?
- ¿Cómo reaccionará ante un evento concreto?

### Plantillas útiles

```text
El sistema deberá permitir a [actor] [verbo en infinitivo] [objeto] [condición].
```

```text
Cuando ocurra [evento], el sistema deberá [respuesta observable].
```

### Ejemplos

- El sistema deberá permitir al operador registrar un incidente asociado a un dispositivo.
- El sistema deberá permitir al ciudadano consultar el estado del tránsito por zona.
- Cuando un sensor detecte una temperatura superior al límite configurado, el sistema deberá generar una alerta.
- El sistema deberá almacenar la fecha, la ubicación y el estado de cada incidente.

## 2. Requisito no funcional — RNF

Indica **cómo debe comportarse el sistema** o qué restricción debe respetar. Define rendimiento, seguridad, disponibilidad, compatibilidad, normas, tecnología obligatoria u otras cualidades.

Responde preguntas como:

- ¿Con qué velocidad debe responder?
- ¿Cuánto tiempo debe estar disponible?
- ¿Qué protección deben tener los datos?
- ¿Qué plataforma, norma o tecnología debe respetar?
- ¿Con qué otros sistemas debe comunicarse?

### Plantilla útil

```text
[El sistema o la función] deberá [atributo medible] [umbral] [condición de medición].
```

### Ejemplos

- Las consultas de tránsito deberán responder en menos de dos segundos.
- La plataforma deberá mantener una disponibilidad mensual mínima del 99,5 %.
- Los datos intercambiados entre sensores y servidores deberán transmitirse cifrados.
- El sistema deberá poder utilizarse desde las dos últimas versiones de Chrome y Firefox.

## 3. Diferencia central

| Pregunta | RF | RNF |
|---|---|---|
| ¿Qué describe? | Una función, servicio o comportamiento. | Una calidad o restricción. |
| ¿Se relaciona con actores? | Normalmente sí. | Puede afectar a todo el sistema o a una función. |
| ¿Origina casos de uso? | Generalmente sí. | Normalmente condiciona los casos de uso. |
| Forma habitual | Actor + acción + objeto. | Calidad + métrica + umbral. |
| Ejemplo | Registrar incidente. | Registrar el incidente en menos de dos segundos. |

Regla mental:

> **RF = qué hace. RNF = con qué calidad o bajo qué restricción lo hace.**

## 4. Clasificación de RNF utilizada en la materia

### Requisitos del producto

Definen características del propio software:

- Rendimiento y tiempo de respuesta.
- Memoria o espacio requerido.
- Fiabilidad y disponibilidad.
- Portabilidad y compatibilidad.
- Seguridad y usabilidad.

### Requisitos organizacionales

Surgen de políticas y decisiones de la organización:

- Estándares y procesos obligatorios.
- Lenguaje, motor de base de datos o tecnología requerida.
- Fechas y condiciones de entrega.
- Documentación exigida.

### Requisitos externos

Provienen del entorno del sistema:

- Interoperabilidad con otros sistemas.
- Leyes y reglamentaciones.
- Requisitos éticos.
- Condiciones impuestas por instituciones externas.

## 5. Condiciones de un buen requisito

### Correcto

Representa una necesidad real del cliente o del caso.

### Consistente

No contradice otro requisito.

### Completo

Contiene la información necesaria para comprenderlo y probarlo.

### Realista

Puede implementarse con los recursos y tecnologías disponibles.

### Necesario

Su ausencia produciría una deficiencia relevante en el sistema.

### Verificable

Puede demostrarse mediante una prueba o inspección.

### Rastreable

Puede vincularse con una necesidad, un actor, un caso de uso y posteriormente una prueba.

## 6. Método para extraer requisitos de un caso

### Paso 1 — Marcar actores

Buscar personas, roles, organizaciones o sistemas externos:

```text
operador, ciudadano, administrador, sensor, servicio meteorológico
```

### Paso 2 — Marcar verbos

Buscar acciones o necesidades:

```text
registrar, consultar, modificar, alertar, supervisar, generar
```

### Paso 3 — Identificar objetos y datos

```text
incidente, semáforo, medición, alerta, zona, dispositivo
```

### Paso 4 — Reconocer eventos y reglas

```text
si la temperatura supera el límite
cuando un semáforo deja de responder
solo si el operador está autenticado
```

### Paso 5 — Buscar cualidades y restricciones

```text
tiempo de respuesta, disponibilidad, seguridad, compatibilidad, legislación
```

### Paso 6 — Redactar y verificar

Comprobar que cada requisito sea claro, necesario, posible y demostrable.

## 7. Errores frecuentes

### Requisito demasiado vago

Mal:

```text
El sistema enviará notificaciones.
```

Mejor:

```text
Cuando un dispositivo informe una falla crítica, el sistema deberá enviar una alerta al operador responsable de la zona.
```

### RNF imposible de medir

Mal:

```text
El sistema deberá ser rápido y fácil de usar.
```

Mejor:

```text
El panel principal deberá cargarse en menos de tres segundos con 100 usuarios concurrentes.
```

### Describir la solución técnica sin necesidad

Mal:

```text
El sistema usará tres clases Java y un ArrayList.
```

Eso es una decisión de diseño, salvo que el caso imponga expresamente esa tecnología.

### Confundir seguridad funcional con calidad de seguridad

- “El sistema permitirá al operador iniciar sesión” es un **RF**.
- “Las contraseñas deberán almacenarse utilizando un algoritmo de hash seguro” es un **RNF de seguridad**.

## 8. Cómo defenderlos oralmente

Respuesta modelo para un RF:

> Es funcional porque describe una acción observable que el sistema debe ofrecer a un actor. En este caso, el operador necesita registrar incidentes, por lo que después puede originar el caso de uso «Registrar incidente».

Respuesta modelo para un RNF:

> Es no funcional porque no agrega una nueva operación del usuario, sino que establece una condición de calidad sobre una función. Además, es verificable porque define un tiempo máximo de respuesta.

## 9. Comprobación rápida

Antes de entregar, preguntar:

1. ¿Tiene un solo significado?
2. ¿Indica quién necesita la función cuando corresponde?
3. ¿La acción es concreta y observable?
4. ¿El RNF tiene una métrica o condición comprobable?
5. ¿Se contradice con otro requisito?
6. ¿Podría diseñarse una prueba para verificarlo?

## Resumen de memoria

```text
RF  = actor + acción + objeto + condición
RNF = calidad/restricción + métrica + umbral + condición

RF  → ayuda a descubrir casos de uso
RNF → condiciona el diseño y las pruebas
```
