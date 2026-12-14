# Práctica 5 Listas por Recursión 

## Objetivo de la práctica

Considero que el objetivo de esta práctica es poder operar todos los elementos de una lista recursivamente con la estructura de cola y cabeza, para recorrer toda la lista. 
Además de prácticar la implementación de de guardas con los que se establecen condiciones y patrones para evitar errores en las funciones. 

* Tiempo empleado: Para está práctica invertí masomenos 1 hora lo que pues es rápido a comparación de las prácticas anteriores.

### ¿Qué es la Recursión de cola (*tail recursion*)?

De acuerdo a lo que busque, es una forma de recursividad donde la llamada recursiva utiliza un nuevo parámetro llamado "acumulador" donde va guardando el resultado y al final es lo que devuelve. A diferencia de la tradicional donde la llamada recursiva es una operación con la misma función por lo que para devolver algo debe desarrollar toda la lista y hacer la operación correspondiente. 

#### Tradicional                                                                     De cola 

suma :: [Int] -> Int  /*Firma*/                                       suma :: [Int] -> Int /*Firma de la función principal*/
suma [] = 0           /*Caso Base*/                                   suma xs = auxiliar xs 0 /*Caso recursivo*/
suma (x:xs) = x + suma xs  /*Caso recursivo*/                         auxiliar :: [Int] -> Int -> Int /*Firma del acumulador*/
                                                                      auxiliar [] acumulador = acumulador /*Acumulador*/
                                                                      auxiliar (x:xs) acumulador = 
                                                                         auxiliar xs (acumulador + x) /*Caso recursivo*/

### ¿Cuál es la relación entre las funciones de orden superior foldr y foldl con este tipo de recursión?

La diferencia entre las funciones esque foldr significa *fold right* (plegado por la derecha) que lo que hace es que empieza leyendo la lista de derecha a izquierda, es decir, empieza por el último elemento. 
Y la funcion foldl significa *fold left* (plegado por la izquierda) que empieza con la lista de izquierda a derecha, es decir, por el primer elemento de la lista. 

Las dos son útiles dependiendo de lo que se tenga que lograr/realizar.