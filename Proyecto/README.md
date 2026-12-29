# PROYECTO: Metrobús me lleva a casa

## Objetivo 

Considero que el objetivo es poner en práctica todo lo aprendido anteriormente de las prácticas con un sistema de un contexto real 
que es el sistema de movilidad del Metrobús,con todas las estrcuturas vistas y como operarlas.
Además de tener cierta "introducción" al lenguaje de LaTex para desarrollar la documentación del proyecto con ayuda de una IA y la plataforma de Youtube.

* Tiempo empleado: 7-10 horas debido a la documentación e implementación de las funciones, corrección de errores y pruebas a las funciones

## Funcionamiento 

EL proyecto se desarrollo en **Haskell** en el cual se construyeron 4 líneas (Linea1, Linea2, Linea3, Linea7) utilizando listas para las Estaciones de cada una y apartir de estas generar otras listas o arboles balanceados.
El proyecto consta de 3 archivos:

    * Modulo LineasMetrobus: con los datos de la red con los que se operará
    * Modulo Auxiliar: con funciones de apoyo para el completo funcionamiento del archivo principal
    * Archivo principal: contiene todas las funciones requeridas en el desarrollo del proyecto.

Las funciones podemos divirlas en 3 grupos:

    * Consultas de líneas:
        * estacionesLinea: Recibe una linea y cuenta las estaciones que contiene, si no existe la linea devolverá 0.
        * totalEstaciones: No recibe nada y cuando es llamada devuelve el total de todas las estaciones de las 4 líneas.
        * transbordos: Recibe dos líneas distintas, verifica que existan y devuelve una lista con las estaciones que comparten las dos líneas.
        * existeEstacion: Recibe una estación y una línea, busca si la estacion está en la línea y devuelve un valor booleano.
        * agregaEstacion: Añade una nueva estación a una línea existente y devuelve la lista actualizada.

    * Trayecto:
        * trayecto: Dadas dos estaciones y una línea verifica que exista la línea y las dos estaciones en la línea, y devuelve una lista con las estaciones entre las que se recibieron.
        * arbolTrayecto: Recibe el resultado generado por la funcion **trayecto**, divide la lista a la mitad y la voltea para que contruya un arbol binario cuya raíz sea el centro del trayecto y devuelve el arbol.

    * Operaciones con arboles de trayecto:
        * estacionesTerminales: Recibe un arbol binario y devuelve la lista de estaciones ubicadas en las hojas de arbol.
        * estacionesComun: Recibe dos arboles binarios y compara que estaciones en comun tienen, devuelve la lista con las estaciones que compartan.
        * perteneceTrayecto: Recibe una estacion y un arbolTrayecto y verifica que la estacion sea parte del arbol binario devolviendo un booleano.

## Ejemplos de uso 

### Requisitos previos
Tener instalado **GHC** (Glasgow Haskell Compiler) y su intérprete interactivo **GHCi**. Asegurando de que el archivo principal, LineasMetrobus.hs y Auxiliar.hs se encuentren en la misma carpeta.

### ¿Cómo ejecutarlo?

1. Abre una terminal y ubicandose en la carpeta del proyecto.
2. Inicia GHCi cargando el archivo principal (reemplaza Main.hs por el nombre real de tu archivo):
```
ghci Main.hs
```

### Uso de funciones
```
ghci> estacionesLinea linea1
46

ghci> totalEstaciones
147

ghci> transbordos linea1 linea2
[Estacion "Nuevo Leon"]

ghci> existeEstacion (Estacion "Nuevo Leon") linea1
(True,[])

ghci> agregaEstacion (Estacion "Nueva Estacion") linea1

ghci> trayecto (Estacion "Viaducto") (Estacion "Amores") linea2
[Estacion "Viaducto",Estacion "Amores"]

ghci> arbolTrayecto (Estacion "Tacubaya") (Estacion "Patriotismo") linea2
AB (Estacion "De La Salle") (AB (Estacion "Tacubaya") Vacio Vacio) (AB (Estacion "Patriotismo") Vacio (AB (Estacion "Parque Lira") Vacio Vacio))

ghci> let a1 = AB (Estacion "Tacubaya") (AB (Estacion "Parque Lira") Vacio Vacio) (AB (Estacion "De La Salle") Vacio Vacio)
ghci> let a2 = AB (Estacion "De La Salle") (AB (Estacion "Patriotismo") Vacio Vacio) (AB (Estacion "Tacubaya") Vacio Vacio)

ghci> estacionesTerminales (AB (Estacion "Tacubaya") Vacio Vacio)
[Estacion "Tacubaya"]

ghci> estacionesComun a1 a2
[Estacion "Tacubaya",Estacion "De La Salle"]

ghci> perteneceTrayecto (Estacion "Tacubaya") a1
True
```

## Notas

* La estación que se añadio esta en la línea 1, para entenderse se deben deletrear las primeras 3 letras.

El proyecto fue desarrollado de manera individual, únicamente opera con 4 rutas del sistema de Red Metrobús, además de que el nombre de las estaciones por cuestiones de visualización al mostrar la lista de las estaciones se tuvo que borrar los acentos y cambiar la letra ñ por (ni), esto también incluye "lineax" (sin acento, donde x es 1,2,3 o 7). 
En el tipo de dato Linea contiene más identificadores para cada línea (colorLinea,id,nombreLinea) de los que casi no se utilizaron para el desarrollo del proyecto por no ser indispensables, pero pueden usarse para mejorar el mismo proyecto en un futuro. 