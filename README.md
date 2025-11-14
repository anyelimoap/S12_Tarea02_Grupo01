
# README – Extensión de la Estructura Condicional *SI* en ZLang

## Introducción

Este proyecto implementa un **intérprete simple del lenguaje ZLang** utilizando **Flex y Bison**, al cual se le ha extendido la funcionalidad para permitir que la instrucción condicional:

```
SI <condición> ENTONCES
    <instrucciones>
FIN
```


## Objetivos de la Actividad

### Objetivo General

Modificar el archivo `zlang1.y` para que la instrucción `SI ... ENTONCES ... FIN` permita ejecutar **una secuencia de instrucciones**, no solo una.

### Objetivos Específicos

* Extender la gramática para aceptar múltiples instrucciones dentro del condicional.
* Ejecutar correctamente el bloque completo únicamente si la condición se cumple.
* Probar el funcionamiento con ejemplos que incluyan variables, asignación y uso del SI.

---

## Implementación Realizada

### Gramática extendida

Se agregó una regla que permite agrupar múltiples instrucciones:

```bison
bloqueInstrucciones:
      instruccion
    | bloqueInstrucciones instruccion
    ;
```

Esto habilita secuencias como:

```
SI x = 5 ENTONCES
    MOSTRAR x;
    x = 10;
    MOSTRAR x;
FIN
```

### Control de ejecución del bloque

Se incorporó una bandera global:

```c
int ejecutar_bloque = 1;
```

Esta bandera **determina si las instrucciones deben ejecutarse** o solo reconocerse sintácticamente.

* Si la condición del SI es verdadera → `ejecutar_bloque = 1`
* Si es falsa → `ejecutar_bloque = 0`
* Al terminar el bloque (FIN) → se restablece a `1`

La regla del SI quedó así:

```bison
SI condicion ENTONCES {
      if ($2)
          ejecutar_bloque = 1;
      else
          ejecutar_bloque = 0;
}
bloqueInstrucciones FIN {
      ejecutar_bloque = 1;
}
```

### Ejecución condicionada de instrucciones

Todas las instrucciones del lenguaje verifican la bandera:

```c
if (ejecutar_bloque) crear($2);
if (ejecutar_bloque) asignar($1, $3);
if (ejecutar_bloque) mostrar($2);
```

Esto garantiza que:

✔ El bloque completo se ejecuta solo si la condición es verdadera.
✔ La sintaxis se valida tanto si se ejecuta como si no.

---


## Conclusiones

* La extensión del condicional permitió integrar múltiples instrucciones sin alterar la estructura original del archivo.
* Se implementó un mecanismo de control simple, efectivo y suficiente para el nivel de complejidad del lenguaje.
* La solución funciona correctamente para todas las instrucciones del lenguaje ZLang definidas en esta versión.

---

## Archivos Incluidos

* `zlang1.y` — archivo Bison con la gramática extendida
* `lex.yy.c` (generado por Flex)
* `y.tab.c`, `y.tab.h` (generados por Bison)
* `README.md` 

---
