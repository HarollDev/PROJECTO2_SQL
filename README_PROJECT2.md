# Data Project SQL 2 – Análisis de alquiler de películas

## 1. Descripción del proyecto

Este proyecto consiste en analizar una base de datos de alquiler de películas utilizando SQL.

La base de datos recoge información sobre películas, clientes, actores, categorías, tiendas, trabajadores, inventario, alquileres y pagos.

El objetivo no ha sido únicamente resolver consultas, sino entender cómo se conectan las tablas entre sí y cómo transformar preguntas en respuestas útiles para el negocio.

Las consultas completas están incluidas en el archivo '**DataProject**' del repositorio.

---

## 2. Objetivo del análisis

El objetivo principal del proyecto fue responder preguntas sobre el funcionamiento de un negocio de alquiler de películas.

Algunas de las preguntas trabajadas fueron:

- ¿Qué películas existen en el catálogo?
- ¿Qué categorías tienen más películas o más alquileres?
- ¿Qué clientes alquilan más?
- ¿Qué actores participan en más películas?
- ¿Qué películas tienen mayor duración?

---

## 3. Herramientas utilizadas

- PostgreSQL
- DBeaver

---

## 4. Datos utilizados

La base de datos utilizada representa un negocio de alquiler de películas.

Las tablas principales de información son:

| Área       | Qué representa                            |
| ---------- | ----------------------------------------- |
| Películas  | Catálogo de películas disponibles.        |
| Actores    | Personas que participan en las películas. |
| Categorías | Género o tipo de película.                |
| Clientes   | Personas que realizan alquileres.         |
| Alquileres | Registro de cada alquiler realizado.      |
| Inventario | Copias disponibles de cada película.      |
| Pagos      | Importes pagados por los clientes.        |
| Tiendas    | Puntos de venta o alquiler.               |
| Staff      | Personal asociado a las tiendas.          |

---

## 5. Forma de trabajo

Para cada consulta seguí una lógica sencilla:

1. Entender qué pregunta se quería responder.
2. Identificar que dato era el que se quería medir / contabilizar
3. Localizar en qué tabla estaba ese dato.
4. Revisar si hacía falta conectar varias tablas.
5. Elegir la forma más adecuada de obtener el resultado.
6. Validar si el resultado tenía sentido.
7. Documentar la consulta en el archivo SQL.

Este proceso me ayudó a evitar resolver las consultas de forma mecánica y a centrarme en el razonamiento detrás de cada respuesta.

---

## 6. Ejemplos de razonamiento aplicado

### Diferenciar alquiler, inventario y película

Uno de los puntos más importantes fue entender la diferencia entre una película, una copia de inventario y un alquiler.

| Concepto   | Explicación sencilla                                      |
| ---------- | --------------------------------------------------------- |
| Película   | El título registrado en el catálogo.                      |
| Inventario | Una copia concreta de esa película.                       |
| Alquiler   | El registro de que un cliente alquiló una copia concreta. |

Esto es importante porque una misma película puede tener varias copias disponibles, y cada copia puede alquilarse muchas veces.

Por eso, dependiendo de la pregunta, no siempre se debe contar lo mismo.

---

### Contar alquileres no es lo mismo que contar películas distintas

En algunos ejercicios fue necesario distinguir entre:

| Métrica             | Qué responde                             |
| ------------------- | ---------------------------------------- |
| Total de alquileres | Cuántas veces se alquiló algo.           |
| Total de películas  | Cuántos registros de películas aparecen. |
| Películas distintas | Cuántos títulos únicos se alquilaron.    |

Esta diferencia fue clave para no confundir volumen de actividad con variedad de películas.

---

## 7. Decisiones técnicas explicadas de forma sencilla

### Cuando necesitaba unir información

En muchos casos, una sola tabla no tenía toda la información necesaria.

Por ejemplo, para saber qué película alquiló un cliente, fue necesario conectar:

```text
cliente → alquiler → inventario → película
```

Esto permitió reconstruir la historia completa del alquiler.

---

## 8. Validaciones realizadas

Para asegurar que las consultas tenían sentido, realicé varias comprobaciones:

- Comparé totales generales con conteos únicos.
- Revisé si existían registros sin relación.
- Comprobé si algunos resultados se duplicaban por la forma de unir tablas.
- Validé si una métrica debía contar registros totales o elementos únicos.
- Revisé casos con valores vacíos, como fechas de devolución sin completar.
- Comparé resultados intermedios antes de cerrar consultas más complejas.

Estas validaciones fueron importantes porque una consulta puede ejecutarse correctamente, pero no responder bien a la pregunta si la lógica no está bien planteada.

---

## 9. Aprendizajes principales

Los principales aprendizajes del proyecto fueron:

- Antes de escribir una consulta, es importante entender bien la pregunta.
- Ver que datos dispone cada tabla pra el objetivo.
- No todos los datos están en una única tabla.
- Conectar tablas requiere entender qué representa cada campo.
- Contar registros no siempre responde a la misma pregunta que contar elementos únicos.
- Algunas consultas necesitan validaciones adicionales para evitar interpretaciones incorrectas.
- El resultado debe ser comprensible para una persona que necesita tomar decisiones, no solo para quien escribe SQL.
- Documentar el razonamiento ayuda a demostrar criterio analítico.

---

## 10. Archivos del repositorio

| Archivo                        | Descripción                                                            |
| ------------------------------ | ---------------------------------------------------------------------- |
| `README.md`                    | Explicación general del proyecto, metodología y aprendizajes.          |
| `DATAPROJECT.sql`              | Consultas SQL resueltas y comentadas.                                  |
| Diagrama o capturas del modelo | Apoyo visual para entender las relaciones entre tablas, si se incluye. |

---

## 11. Conclusión

Este proyecto me permitió practicar SQL desde una perspectiva analítica y no solo técnica.

El trabajo realizado demuestra capacidad para:

- Entender preguntas de negocio.
- Traducir esas preguntas a consultas sobre datos.
- Relacionar información repartida en varias tablas.
- Validar si los resultados obtenidos tienen sentido.
- Explicar la lógica de forma clara y ordenada.

El valor principal del proyecto está en mostrar que el análisis de datos no consiste solo en obtener resultados, sino en asegurar que esos resultados responden correctamente a la pregunta planteada.
