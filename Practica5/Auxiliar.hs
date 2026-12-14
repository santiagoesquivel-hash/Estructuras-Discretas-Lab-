module Auxiliar where 

{-Función auxiliar suma
    Descripción: Ingresa dos números enteros, realiza su suma mediante recursión y devuelve el resultado como un número 
    entero.
    Uso: suma 5 (-2) = 3
-}
suma :: Int -> Int -> Int  
suma 0 x = x 
suma x 0 = x
suma x y 
    | x > 0 && y > 0 = suma (pred x) (succ y)
    | x < 0 && y < 0  =  (-(suma (-x) (-y)))
    | x < 0 && y > 0 = suma (succ x) (pred y)
    | x > 0 && y < 0 = suma (pred x) (succ y)

{-Función auxiliar divi
    Descripción: Ingresa dos números enteros, realiza su división mediante recursión y devuelve el cociente entero de la 
    operación.
    Uso: divi 10 2 = 5
-}
divi :: Int -> Int -> Int 
divi 0 x = 0
divi x 0 = 0
divi x y 
    | x > 0 && y > 0 =  suma 1 (divi (x-y) y)
    | x < 0 && y < 0 = divi (-x) (-y)
    | x < 0 && y > 0 = (-(divi (-x) (y)))
    | x > 0 && y < 0 = (-(divi(x) (-y)))

{-Función auxiliar multi
    Descripción: Ingresa dos números enteros, realiza su multiplicación mediante sumas recursivas y devuelve el producto como un 
    número entero.
    Uso: multi 4 3 = 12
-}
multi :: Int -> Int -> Int 
multi 0 x = 0 
multi x 0 = 0
multi x y
    | x > 0 && y > 0 = suma x (multi x (y-1))
    | x < 0 && y < 0 = multi (-x) (-y)
    | x < 0 && y > 0 = (-(multi (-x) y))
    | x > 0 && y < 0 = (-(multi (x) (-y))) 

{-Función auxiliar reversa
    Descripción: Ingresa una lista de números enteros y la devuelve con el orden de los elementos invertidos 
    Uso: reversa [1,2,3] = [3,2,1]
-}
reversa :: [Int] -> [Int]
reversa [] = []
reversa [x] = [x]
reversa (x:xs) = reversa xs ++ [x]