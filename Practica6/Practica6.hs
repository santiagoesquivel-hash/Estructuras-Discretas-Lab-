module Practica6 where 
import Auxiliar 

{-Función nVacios
    Descripción: Ingresa un árbol binario y devuelve un número entero que representa la cantidad de nodos vacíos que contiene el 
    árbol. Mediante recursión, suma la cantidad de nodos vacíos de sus dos subárboles.
    Uso: nVacios (AB 4 Vacio (AB 3 Vacio Vacio)) = 3
-}
nVacios :: Arbol a -> Int 
nVacios Vacio = 1
nVacios (AB r ti td) = nVacios ti + nVacios td

{-Función refleja
    Descripción: Ingresa un árbol binario y devuelve otro árbol con sus ramas reflejadas, intercambiando recursivamente el 
    subárbol izquierdo por el derecho y viceversa.
    Uso: refleja (AB 4 (AB 2 Vacio Vacio) (AB 6 Vacio Vacio)) = AB 4 (AB 6 Vacio Vacio) (AB 2 Vacio Vacio)
-}
refleja :: Arbol a -> Arbol a
refleja Vacio = Vacio 
refleja (AB r ti td) = (AB r (refleja td) (refleja ti))

{-Función maximo
    Descripción: Ingresa un árbol binario de enteros y devuelve el valor máximo que contiene. Compara recursivamente el valor de 
    la raíz con los valores máximos de sus subárboles izquierdo y derecho. Si el árbol está vacío, devuelve 0.
    Uso: maximo (AB 4 (AB 2 Vacio Vacio) (AB 6 Vacio Vacio)) = 6
-}
maximo :: Arbol Int -> Int 
maximo (AB r Vacio Vacio) = r
maximo (AB r Vacio td) = max (r) (maximo td)
maximo (AB r ti Vacio) = max (r) (maximo ti)
maximo Vacio = 0
maximo (AB r ti td)  =
                 if r >= (max(maximo ti) (maximo td)) 
                    then r 
                    else max (maximo ti) (maximo td) 
             
{-Función recorrido
    Descripción: Ingresa un árbol binario y un orden de recorrido (PosOrden, PreOrden o InOrden) y devuelve una lista con los 
    elementos del árbol organizados de acuerdo con el recorrido seleccionado.
    PosOrden: Recorre primero el subárbol izquierdo, después el derecho y finalmente la raíz.
    PreOrden: Recorre primero la raíz, después el subárbol izquierdo y finalmente el derecho.
    InOrden: Recorre primero el subárbol izquierdo, después la raíz y finalmente el derecho.
    Uso: recorrido (AB 2 (AB 1 Vacio Vacio) (AB 3 Vacio Vacio)) InOrden = [1,2,3]
-}
recorrido :: Arbol a -> Orden -> [a]
recorrido Vacio _ = []
recorrido (AB r ti td) PostOrden = recorrido ti PostOrden ++ recorrido td PostOrden ++ [r]
recorrido (AB r ti td) PreOrden = r:recorrido ti PreOrden ++ recorrido td PreOrden
recorrido (AB r ti td) InOrden = recorrido ti InOrden ++ (r:recorrido td InOrden)

{-Función esBalanceado
    Descripción: Ingresa un árbol binario y devuelve un valor booleano que indica si está balanceado. Comprueba que la diferencia 
    de altura entre los subárboles izquierdo y derecho de cada nodo esté entre -1 y 1. También verifica recursivamente que ambos 
    subárboles estén balanceados.
    Uso: esBalanceado (AB 2 (AB 1 Vacio Vacio) (AB 3 Vacio Vacio)) = True
-}
esBalanceado :: Arbol a -> Bool
esBalanceado Vacio = True
esBalanceado (AB r ti td) =
    let altura1 = ((altura ti) - (altura td)) 
        balanceo = esBalanceado ti && esBalanceado td
    in 
        if (altura1 <= 1) && (altura1 >= -1)  
            then balanceo 
            else False

{-Función listaArbol
    Descripción: Ingresa una lista de elementos ordenables y devuelve un árbol binario de búsqueda (BST) construido mediante la 
    inserción de cada elemento de la lista. El primer elemento se convierte en la raíz y los elementos restantes se insertan 
    respetando el orden de un BST.
    Uso: listaArbol [4,2,6,1,3] = AB 4 (AB 2 (AB 1 Vacio Vacio) (AB 3 Vacio Vacio)) (AB 6 Vacio Vacio)
-}
listaArbol :: Ord a => [a] -> Arbol a
listaArbol [x] = AB x Vacio Vacio 
listaArbol [] = Vacio 
listaArbol (x:xs) = 
                let arbolI = (AB x Vacio Vacio)
                    insertarlista [] arbol = arbol 
                    insertarlista (y:ys) arbol = insertarlista ys (insertar y arbol)   
                in 
                    insertarlista xs arbolI 