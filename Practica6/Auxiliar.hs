module Auxiliar where 

data Arbol a = Vacio | AB a (Arbol a) (Arbol a) deriving (Eq, Ord, Show)
data Orden = InOrden | PreOrden | PostOrden deriving (Eq,Show)

{-Función altura
    Descripción: Ingresa un árbol binario y devuelve un número entero que representa su altura. Calcula recursivamente la altura 
    de sus subárboles y suma uno para contar el nivel correspondiente a la raíz. Si el árbol está vacío, devuelve 0.
    Uso: altura (AB 4 (AB 2 Vacio Vacio) (AB 6 Vacio Vacio)) = 2
-}
altura :: Arbol a -> Int
altura Vacio = 0
altura (AB r ti td) = 1 + max (altura ti) (altura td)

{-Función insertar
    Descripción: Ingresa un elemento y un árbol binario de búsqueda, y devuelve un nuevo árbol con el elemento insertado respetando
    las propiedades de orden del BST. Si el árbol está vacío, el elemento se convierte en una nueva raíz. Si el elemento es menor 
    que la raíz, se inserta en el subárbol izquierdo; si es mayor, se inserta en el derecho. Si el elemento ya existe,no se 
    modifica el árbol.
    Uso: insertar 3 (AB 4 (AB 2 Vacio Vacio) Vacio) = AB 4 (AB 2 Vacio (AB 3 Vacio Vacio)) Vacio
-}
insertar :: Ord a => a -> Arbol a -> Arbol a
insertar a (Vacio) = (AB a Vacio Vacio)
insertar a (AB r ti td)
                    | a == r = AB r ti td  
                    | a < r = AB r (insertar a ti) td
                    | a > r = AB r ti (insertar a td) 