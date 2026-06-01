# Reflexión del mini-proyecto: Sistema básico de biblioteca académica

Durante el desarrollo de este mini-proyecto fue posible comprender la importancia de las bases de datos relacionales para organizar información de manera estructurada y segura. Se identificó cómo un sistema de biblioteca puede presentar problemas cuando la información se administra en hojas de cálculo, ya que pueden existir registros duplicados, pérdida de información y poca trazabilidad de los préstamos realizados.

A través de la implementación del modelo relacional se logró diseñar tablas relacionadas entre sí mediante claves primarias y claves foráneas, permitiendo mantener la integridad de los datos. También se aplicaron restricciones como `NOT NULL`, `UNIQUE` y `CHECK`, las cuales ayudan a evitar errores como correos duplicados, ISBN repetidos o estados de préstamo inválidos.

Otro aprendizaje importante fue el uso de consultas SQL para recuperar información útil del sistema, como listar libros con sus autores, consultar préstamos activos o identificar usuarios con más préstamos realizados. Esto permitió comprender cómo las relaciones entre tablas facilitan la generación de reportes y consultas.

Adicionalmente, el uso de Docker y pgAdmin permitió trabajar con un entorno controlado para PostgreSQL, facilitando la ejecución y administración de la base de datos sin depender de instalaciones locales complejas.

Como conclusión, este proyecto permitió fortalecer conocimientos sobre modelado relacional, restricciones de integridad, consultas SQL y el uso de herramientas modernas para la administración de bases de datos, entendiendo cómo estos elementos ayudan a construir sistemas más organizados, seguros y escalables.
