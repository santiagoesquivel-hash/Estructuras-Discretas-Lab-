# Práctica 6 : Árboles Binarios 

## Objetivo 
Considero que el objetivo es poder identificar la estructura de los Árboles binarios de manera gŕafica y escrita, además de poder operarlos recursivamente para analizarlos, crearlos y modificarlos además de poder introducir de manera más concreta las funciones foldl y foldr.

* Tiempo empleado en la práctica: 3-4 horas, por errores de sintaxis y poder contemplar todos los casos del test.  

## Crear dos Árboles Binarios
* *(AB 1 (AB 9 Vacio (AB 7 Vacio Vacio))(AB 8 (AB 7 Vacio (AB 7 Vacio Vacio))(AB 8 Vacio (AB 8 Vacio(AB 8 Vacio Vacio)))))*
``` mermaid 
%%{init: {'flowchart':{'curve': 'linear'}}}%%
    graph TB
    A((1)) --- B((9))
    A --- C((8))
    B --- X1
    B --- D((7))
    C --- E((7))
    C --- F((8))
    E --- X2
    E --- J((7))
    D --- X3
    D --- G((7))
    F --- X4
    F --- H((8))
    H --- X5
    H --- I((8))

    style X1 fill: transparent,stroke:transparent,color:transparent
    style X2 fill: transparent,stroke:transparent,color:transparent
    style X3 fill: transparent,stroke:transparent,color:transparent
    style X4 fill: transparent,stroke:transparent,color:transparent
    style X5 fill: transparent,stroke:transparent,color:transparent

    linkStyle 2,6,8,10,12 stroke:transparent
```     
* *(AB 10 (AB 8 (AB 6 (AB 4 Vacio Vacio)(AB 4 Vacio Vacio)) Vacio)(AB 2 (AB 4 (AB 6 (AB 8 Vacio Vacio)(AB 8 Vacio Vacio)) Vacio) Vacio))*

``` mermaid 
%%{init: {'flowchart':{'curve': 'linear'}}}%%
    graph TB
    A((10)) --- B((8))
    A --- C((2))
    B --- D((6))
    B --- X1
    D --- E((4))
    D --- F((4))
    C --- G((4))
    C --- X2
    G --- H((6))
    G --- X3
    H --- I((8))
    H --- J((8))

    style X1 fill: transparent,stroke:transparent,color:transparent
    style X2 fill: transparent,stroke:transparent,color:transparent
    style X3 fill: transparent,stroke:transparent,color:transparent

    linkStyle 3,7,9 stroke:transparent
```   

## Crear la representación visual de los siguientes Árboles Binarios 

* *(AB 4 Vacio (AB 3 Vacio (AB 5 Vacio Vacio)))*

``` mermaid 
%%{init: {'flowchart':{'curve': 'linear'}}}%%
    graph TB
    A((4)) --- X1
    A --- B((3))
    B --- X2
    B --- C((5))

    style X1 fill:transparent,stroke:transparent,color:transparent
    style X2 fill:transparent,stroke:transparent,color:transparent

    linkStyle 0,2 stroke:transparent
``` 

* *(AB 3 (AB 7 (AB 12 Vacio Vacio) Vacio) (AB 6 (AB 11 Vacio Vacio) (AB 10 Vacio Vacio)))*

``` mermaid 
%%{init: {'flowchart':{'curve': 'linear'}}}%%
    graph TB
    A((3))---B((7))
    A---C((6))
    B---D((12))
    B---X
    C---E((11))
    C---F((10))

    style X fill:transparent,stroke:transparent,color:transparent
    linkStyle 3 stroke:transparent
``` 

* *(AB 8 (AB 6 (AB 1 Vacio (AB 4 (AB 2 Vacio Vacio) Vacio))(AB 7 Vacio Vacio))(AB 15 Vacio Vacio))*

``` mermaid 
%%{init: {'flowchart':{'curve': 'linear'}}}%%
    graph TB
    A((8))---B((6))
    A---C((15))
    B---D((1))
    B---E((7))
    D---X1
    D---F((4))
    F---G((2))
    F---X2
    style X1 fill:transparent,stroke:transparent,color:transparent
    style X2 fill:transparent,stroke:transparent,color:transparent

    linkStyle 4,7 stroke:transparent
``` 
## Preguntas 

### De acuerdo con el ejemplo de la función foldl o foldr, ¿el árbol resultante es un BST balanceado?

En el ejemplo y aprovechando mi función esBalanceado el Árbol que resulta con las dos funciones no es balanceado. 

### De manera conceptual, ¿cuál sería la idea para que foldr o foldl nos ayude a insertar BST balanceados?

Considero que estas funciones nos ayudarían a insertar elementos a un árbol BST balanceado dada una lista ordenada de mayor a menor o viceversa el árbol generado puede cambiar dependiendo de cual usemos, pudiendo generar un árbol balanceado. Pero como se mencionó primero se deberá organizar la lista para que el elemento del "medio" quede primero o último para que los demás se repartan en cada lado. 

### ¿Cuáles son las ventajas que tienen las funciones foldl sobre foldr? 

* Con la función foldl se empieza a recorrer la lista de izquierda a derecha 
* El acumulador recibe el resultado del proceso de cada elemento
* Utiliza la recursión de cola
* Es más eficiente en el uso de memoria 

### ¿Cuáles son las ventajas que tienen las funciones foldr sobre foldl? 

* Con la función foldr se empieza a recorrer la lista de derecha a izquierda 
* Cuenta con un acumulador para lograr ese recorrido
* Hace más sencilla la construcción de listas con el operador ":"
* Permite trabajar con listas infinitas dependiendo de la función que trabaje y la evaluación perezosa de Haskell
* El acumulador lo utiliza para combinar cada elemento con el resultado del procesamiento de los elementos consecutivos
