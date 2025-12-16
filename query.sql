Trabajo Práctico - MySQL Veterinaria "Patitas Felices"

2 - Crear la tabla duenos

CREATE TABLE duenos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50),
    apellido VARCHAR(50),
    telefono VARCHAR(20),
    direccion VARCHAR(100)
);

3 - Crear la tabla mascotas

CREATE TABLE mascotas (
    id_mascota INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50),
    especie VARCHAR(30),
    fecha_nacimiento DATE,
    id INT, 
    FOREIGN KEY (id) REFERENCES duenos (id)    
);

4 - Crear la tabla veterinarios

CREATE TABLE veterinarios (
    id_veterinario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50),
    apellido VARCHAR(50),
    matricula VARCHAR(20) UNIQUE,
    especialidad VARCHAR(50)
);

5 - Crear la tabla historial_clinico

CREATE TABLE historial_clinico (
    id_historial_clinico INT AUTO_INCREMENT PRIMARY KEY,
    id_mascota INT, 
    FOREIGN KEY (id_mascota) REFERENCES mascotas (id_mascota),
    id_veterinario INT,
    FOREIGN KEY (id_veterinario) REFERENCES veterinarios (id_veterinario),
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP,
    descripcion VARCHAR(250) NOT NULL
);

6- Insertar registros

- 3 dueños con información completa

INSERT INTO duenos (nombre, apellido, telefono, direccion)
     VALUES
        ("Fabian", "Olivares", "3865636265", "Shipton 962"),
        ("Marcelo", "Veliz", "38156226265", "Mosconi 650"),
        ("Oscar", "Andrada", "3865659245", "Entre Rios 2272"),
        ("Federico", "Leiva", "3816235978", "Av. Belgrano 1491");

- 3 mascotas, cada una asociada a un dueño

INSERT INTO mascotas (nombre, especie, fecha_nacimiento, id)
     VALUES
        ("Gorda", "gato", "20/07/2000", "1"),
        ("Mechudita", "gato", "02/05/2010", "3"),
        ("Lila", "perro", "14/06/2015", "4");

- 2 veterinarios con especialidades distintas

INSERT INTO veterinarios (nombre, apellido, matricula, especialidad)
     VALUES
        ("Ivan", "Fernandez", "3488", "cirugia"),
        ("Guillermo", "Olivares", "8964", "3");

- 3 registros de historial clínico

INSERT INTO historial_clinico (id_mascota, id_veterinario, fecha_registro, descripcion)
     VALUES
        ("1", "2", "25/11/2025", "problemas estomacales"),
        ("3", "1", "30/11/2025", "quebradura"),
        ("2", "1", "05/12/2025", "devuelve la comida");

7- Actualizar registros

Realizar las siguientes actualizaciones:

- Cambiar la dirección de un dueño (por ID o nombre)

UPDATE duenos
SET direccion = 'Marcos Paz 398'
where id = 2;

- Actualizar la especialidad de un veterinario (por ID o matrícula)

UPDATE veterinarios
SET especialidad = 'riñon'
where id_veterinario = 1;

- Editar la descripción de un historial clínico (por ID)

UPDATE historial_clinico
SET descripcion = 'duodeno inflamado'
where id_mascota = 2;

8 - Eliminar registros}}

- Eliminar una mascota (por ID o nombre)

DELETE FROM mascotas WHERE id_mascota = 4;

- Verificar que se eliminen automáticamente los registros del historial clínico asociados (ON DELETE CASCADE)

SELECT *
FROM historial_clinico;

Ahora voy a intentar borrar un veterinario asociado

DELETE FROM veterinarios
WHERE id_veterinario = 2;

MySQL NO eliminina nada automaticamente y devuelve:

Cannot delete or update a parent row: a foreign key constraint fails

• No se borra el veterinario
• No se borra ningun registro del historial
• No existe DELETE CASCADE

9 - JOIN simple

SELECT 
    m.nombre AS nombre_mascota, 
    m.especie,
    CONCAT (d.nombre, '', d.apellido) AS dueno
FROM mascotas m 
JOIN duenos d  
    ON m.id = d.id;

10 - JOIN múltiple con historial

SELECT
     m.nombre AS nombre_mascota,
     m.especie,
     CONCAT(d.nombre, '',d.apellido) AS dueno, 
     CONCAT(v.nombre, '',v.apellido) AS veterinario,
     h.fecha_registro,
     h.descripcion
FROM historial_clinico h
JOIN mascotas m
     ON h.id_mascota = m.id_mascota
JOIN duenos d
     ON m.id = d.id
JOIN veterinarios v
     ON h.id_veterinario = v.id_veterinario;

