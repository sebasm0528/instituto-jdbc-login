# instituto-jdbc-login

Sistema academico en consola (Java + JDBC + MySQL) con login por usuario y contrasena, autorizacion por perfil (ESTUDIANTE / PROFESOR) y registro de calificaciones. ESFOT - Programacion Orientada a Objetos.

## Instalacion del driver
1. Abrir el proyecto en IntelliJ IDEA.
2. File > Project Structure > Libraries > + > Java y seleccionar el jar de MySQL Connector/J (descarga: https://dev.mysql.com/downloads/connector/j/).
3. Usar MySQL 8.0.16 o posterior (restricciones CHECK).

## Base de datos
En phpMyAdmin, abrir SQL y ejecutar `sql/instituto.sql` (crea las cuatro tablas en orden de dependencia: estudiantes, asignaturas, usuarios, notas, con datos ficticios). Ejecutarlo una sola vez.

## Variables de entorno
En IntelliJ: Run > Edit Configurations > Environment variables. Definir:
- `MYSQL_USER`
- `MYSQL_PASSWORD`

con los valores locales. No se publican credenciales.

## Ejecucion
Ejecutar Main en IntelliJ IDEA. Toda la interaccion es por consola.

## Cuentas de prueba
| Usuario  | Contrasena | Perfil     |
|----------|-----------|------------|
| ana      | ana123    | ESTUDIANTE |
| luis     | luis123   | ESTUDIANTE |
| profesor | profe123  | PROFESOR   |


## Resultados de las pruebas
- [x] Credenciales incorrectas: acceso rechazado.
- [x] Profesor: inserta y consulta notas de ambos estudiantes.
- [x] Ana y Luis: cada uno consulta unicamente sus notas.
- [x] Nota -1, 11 o NaN: rechazada.
- [x] ID inexistente: MySQL rechaza la insercion por clave foranea.
- [x] Nota duplicada: MySQL rechaza la segunda insercion.
- [x] Entrada no numerica: el menu continua.
- [x] Cerrar sesion: permite ingresar con otro perfil.
