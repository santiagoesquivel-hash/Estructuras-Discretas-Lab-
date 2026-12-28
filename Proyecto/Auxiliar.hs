module Auxiliar where

import LineasMetrobus 

{-Función contarEstaciones
    Descripción: Ingresa una lista de estaciones y devuelve un número entero que representa la cantidad de elementos que
    contiene. Si la lista está vacía, devuelve 0. En caso contrario, suma 1 y cuenta recursivamente el resto de la lista.
    Uso: contarEstaciones [Estacion "Viaducto", Estacion "Amores"] = 2
-}
contarEstaciones :: [Estacion] -> Int 
contarEstaciones [] = 0
contarEstaciones (x:xs) = 1 + contarEstaciones (xs)

{-Función compartirEstacion
    Descripción: Ingresa dos listas de estaciones y devuelve una lista con las estaciones que aparecen en ambas. Si alguna
    de las listas está vacía, devuelve una lista vacía. Comprueba si la cabeza de la primera lista existe en la segunda
    mediante exisEstacion; si es así, la agrega al resultado y continúa recursivamente con el resto de las listas.
    Uso: compartirEstacion [Estacion "Nuevo Leon", Estacion "Amores"] [Estacion "Nuevo Leon"] = [Estacion "Nuevo Leon"]
-}
compartirEstacion :: [Estacion] -> [Estacion] -> [Estacion]
compartirEstacion [] [] = []
compartirEstacion [] (x:xs) = []
compartirEstacion (x:xs) [] = []
compartirEstacion (x:xs) (y:ys) 
                    | exisEstacion x (y:ys) = x:(compartirEstacion xs (y:ys))
                    | otherwise = compartirEstacion xs (y:ys)

{-Función exisEstacion
    Descripción: Ingresa una estación y una lista de estaciones y devuelve un valor booleano que indica si la estación se
    encuentra en la lista. Si la lista está vacía, devuelve False. Si la estación coincide con la cabeza de la lista,
    devuelve True; de lo contrario, continúa buscando recursivamente en el resto de la lista.
    Uso: exisEstacion (Estacion "Tacubaya") [Estacion "Tacubaya", Estacion "Parque Lira"] = True
-}
exisEstacion :: Estacion -> [Estacion] -> Bool
exisEstacion _ [] = False
exisEstacion a (x:xs) = if (a == x)
                    then True
                    else exisEstacion a xs

{-Función comparten
    Descripción: Ingresa una estación, una línea y la red del Metrobús, y devuelve una lista con los nombres de las demás
    líneas de la red que también contienen esa estación. Si la lista de líneas está vacía, devuelve una lista vacía.
    Comprueba que cada línea sea distinta a la línea ingresada y que contenga la estación; si se cumple, agrega su nombre.
    Uso: comparten (Estacion "Nuevo Leon") linea1 redMetrobus = ["Linea 2"]
-}
comparten :: Estacion -> Linea -> RedMetrobus -> [String]
comparten _ _ [] = [] 
comparten x l1 (l:ls) 
                | l /= l1 && exisEstacion x (estaciones l) = (nombreLinea l):comparten x l1 ls
                | otherwise = comparten x l1 ls 

{-Función existeLinea
    Descripción: Ingresa una línea y la red del Metrobús, y devuelve un valor booleano que indica si dicha línea existe en
    la red. Si la red está vacía, devuelve False. Compara el nombre de la línea buscada con el de cada línea de la red
    recursivamente hasta encontrar una coincidencia.
    Uso: existeLinea linea2 redMetrobus = True
-}
existeLinea :: Linea -> RedMetrobus -> Bool
existeLinea linea [] = False
existeLinea linea (l:ls) = if ((nombreLinea linea) == (nombreLinea l)) 
                                then True 
                                else existeLinea linea ls

{-Función agregar
    Descripción: Ingresa una estación y una lista de estaciones y devuelve la lista con la nueva estación agregada al final.
    Si la lista está vacía, coloca la estación en una lista unitaria; de lo contrario, conserva la cabeza y continúa
    recursivamente hasta el final de la lista.
    Uso: agregar (Estacion "Nueva") [] = [Estacion "Nueva"]
-}
agregar :: Estacion -> [Estacion] -> [Estacion]
agregar x [] = [x]
agregar x (y:ys) = y:(agregar x ys)

{-Función encadena
    Descripción: Ingresa una estación destino y una lista de estaciones, y devuelve el recorrido desde el inicio de la lista
    hasta encontrar dicha estación (incluyéndola). Si la lista está vacía, devuelve una lista vacía. Si encuentra la
    estación, se detiene y la devuelve en una lista; si no, conserva la cabeza y sigue recorriendo la lista.
    Uso: encadena (Estacion "De La Salle") [Estacion "Parque Lira", Estacion "De La Salle", Estacion "Patriotismo"] 
    = [Estacion "Parque Lira", Estacion "De La Salle"]
-}
encadena :: Estacion -> [Estacion] -> [Estacion]
encadena _ [] = []
encadena a (x:xs) = if (a == x)
                        then [x]
                        else x:(encadena a xs)

{-Función estacionesTrayecto
    Descripción: Ingresa una estación de origen, una de destino y una lista de estaciones, y devuelve una lista con las
    estaciones comprendidas entre ambas. Si la lista está vacía, devuelve []. Si origen y destino son iguales y coinciden
    con la estación actual, devuelve solo esa estación. Cuando encuentra el origen, usa encadena para obtener el resto del
    recorrido hasta el destino; si no lo ha encontrado, sigue buscando recursivamente.
    Uso: estacionesTrayecto (Estacion "Viaducto") (Estacion "Amores") [Estacion "Viaducto", Estacion "Amores", Estacion "Etiopia"]
    = [Estacion "Viaducto", Estacion "Amores"]
-}
estacionesTrayecto :: Estacion -> Estacion -> [Estacion] -> [Estacion]
estacionesTrayecto _ _ [] = [] 
estacionesTrayecto a b (x:xs) 
                        | a == b && a == x = [x]
                        | a == x = x:(encadena b xs)
                        | a /= x = estacionesTrayecto a b xs
                        | otherwise = [] 
{-Función dividirEstaciones
    Descripción: Ingresa una lista de estaciones y un acumulador de dos listas (inicialmente vacías), y reparte las
    estaciones alternadamente en ambas listas (invirtiendo el orden de inserción). Si queda un solo elemento, lo agrega a
    la primera lista. Cuando la lista original se vacía, devuelve la tupla con las dos listas resultantes.
    Uso: dividirEstaciones [Estacion "A", Estacion "B", Estacion "C"] ([],[]) = ([Estacion "C", Estacion "A"], [Estacion "B"])
-}
dividirEstaciones :: [Estacion] -> ([Estacion],[Estacion]) -> ([Estacion],[Estacion]) 
dividirEstaciones [] (xs,ys)= (xs,ys)
dividirEstaciones [x] (xs,ys)= (x:xs,ys)
dividirEstaciones (x:y:zs) (xs,ys)= dividirEstaciones zs ((x:xs),(y:ys)) 

{-Función raiz
    Descripción: Ingresa una lista de estaciones y devuelve el primer elemento de la lista para usarlo como raíz del árbol.
    Si la lista está vacía, lanza un error indicando que no hay estación.
    Uso: raiz [Estacion "Tacubaya", Estacion "Parque Lira"] = Estacion "Tacubaya"
-}
raiz :: [Estacion] -> Estacion
raiz [] = error "no hay estacion"
raiz (x:xs) = x 

{-Función altura
    Descripción: Ingresa un árbol binario y devuelve un número entero que representa la cantidad de nodos que contiene
    (usado como criterio para mantener balanceados los subárboles al insertar). Si el árbol está vacío, devuelve 0; de lo
    contrario, suma 1 más la cantidad de nodos de sus subárboles izquierdo y derecho.
    Uso: altura (AB (Estacion "Tacubaya") Vacio Vacio) = 1
-}
altura :: Arbol a -> Int
altura Vacio = 0
altura (AB r ti td) = 1 + altura ti + altura td 

{-Función insertar
    Descripción: Ingresa un elemento y un árbol binario, y devuelve el árbol con el elemento insertado de forma balanceada.
    Si el árbol está vacío, crea una hoja con el elemento. Si no, compara el tamaño de los subárboles mediante altura e
    inserta en el subárbol que tenga menos nodos (o en el derecho si tienen el mismo tamaño).
    Uso: insertar (Estacion "Amores") (AB (Estacion "Viaducto") Vacio Vacio) 
    = AB (Estacion "Viaducto") Vacio (AB (Estacion "Amores") Vacio Vacio)
-}
insertar :: a -> Arbol a -> Arbol a
insertar a (Vacio) = (AB a Vacio Vacio)
insertar a (AB r ti td)
                    | altura ti >= altura td = AB r ti (insertar a td)
                    | altura ti < altura td = AB r (insertar a ti) td
                    
{-Función listaArbol
    Descripción: Ingresa una lista de elementos y devuelve un árbol binario que los contiene. Si la lista está vacía,
    devuelve Vacio. Si tiene un solo elemento, devuelve una hoja. Para listas más grandes, crea un árbol inicial con la
    cabeza de la lista e inserta recursivamente el resto de los elementos mediante insertar y una función auxiliar local.
    Uso: listaArbol [Estacion "Tacubaya", Estacion "Parque Lira"] 
    = AB (Estacion "Tacubaya") Vacio (AB (Estacion "Parque Lira") Vacio Vacio)
-}
listaArbol :: [a] -> Arbol a
listaArbol [x] = AB x Vacio Vacio 
listaArbol [] = Vacio 
listaArbol (x:xs) = 
                let arbolI = (AB x Vacio Vacio)
                    insertarlista [] arbol = arbol 
                    insertarlista (y:ys) arbol = insertarlista ys (insertar y arbol)   
                in 
                    insertarlista xs arbolI 

{-Función buscar
    Descripción: Ingresa una estación y un árbol binario de estaciones, y devuelve un valor booleano que indica si la
    estación se encuentra en el árbol. Si el árbol está vacío, devuelve False. Si la estación coincide con la raíz, devuelve
    True, de lo contrario, busca recursivamente en ambos subárboles.
    Uso: buscar (Estacion "Tacubaya") (AB (Estacion "Tacubaya") Vacio Vacio) = True
-}
buscar :: Estacion -> Arbol Estacion -> Bool
buscar _ Vacio = False
buscar x (AB r ti td) 
                    | x == r = True 
                    | otherwise = (buscar x ti) || (buscar x td) 

{-Función primero
    Descripción: Ingresa una estación y una lista de estaciones y devuelve un número entero que representa la posición
    (índice base 0) en la que aparece dicha estación. Si la lista está vacía, devuelve 0. Si la estación coincide con la
    cabeza, devuelve 0; de lo contrario, suma 1 y continúa buscando recursivamente en el resto de la lista.
    Uso: primero (Estacion "Amores") [Estacion "Viaducto", Estacion "Amores"] = 1
-}
primero :: Estacion -> [Estacion] -> Int  
primero _  [] = 0
primero e1 (x:xs) = if (e1 == x)
                    then 0
                    else 1 + primero e1 xs 

{-Función reversa
    Descripción: Ingresa una lista de estaciones y devuelve la misma lista con los elementos en orden inverso. Si la lista
    está vacía, devuelve una lista vacía. En caso contrario, invierte recursivamente el resto de la lista y concatena la
    cabeza al final.
    Uso: reversa [Estacion "Viaducto", Estacion "Amores"] = [Estacion "Amores", Estacion "Viaducto"]
-}
reversa :: [Estacion] -> [Estacion]
reversa [] = []
reversa (x:xs) = reversa xs ++ [x]