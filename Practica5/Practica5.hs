module Practica5 where 
import Data.Char
import Auxiliar

{-Función hollerBack
    Descripción: Ingresa una cadena de caracteres (String) y devuelve otra cadena convirtiendo cada uno de sus caracteres a 
    mayúsculas mediante recursión.
    Uso: hollerBack "hola" = "HOLA"
-}
hollerBack :: String -> String 
hollerBack [] = ""
hollerBack (x:xs) = toUpper x : hollerBack xs

{-Función decimalBinario
    Descripción: Ingresa un número entero y devuelve una lista de enteros que representa su conversión a número binario. Utiliza 
    la división y el módulo entre 2 para obtener los dígitos binarios.
    Uso: decimalBinario 10 = [1,0,1,0]
-}
decimal_binario :: Int -> [Int]
decimal_binario 0 = [0]
decimal_binario 1 = [1]
decimal_binario x =  decimal_binario (x `div` 2) ++ [x `mod` 2]

{-Función replica
    Descripción: Ingresa dos números enteros, el primero representa el elemento que se desea repetir y el segundo la cantidad de 
    repeticiones. Devuelve una lista de enteros con el elemento repetido.
    Uso: replica 5 3 = [5,5,5]
-}
replica :: Int -> Int -> [Int]
replica x 0 = [] 
replica x y = x: (replica x (y-1))

{-Función longitud
    Descripción: Ingresa una lista de cualquier tipo ([a]) y devuelve un número entero que representa la cantidad de elementos 
    que contiene la lista.
    Uso: longitud [1,2,3,4] = 4
-}
longitud :: [a] -> Int
longitud [] = 0
longitud (x:xs) = 1 + longitud (xs)

{-Función recuperaElemento
    Descripción: Ingresa una lista de cualquier tipo y un número entero que representa el índice del elemento que se desea 
    recuperar. Devuelve el elemento correspondiente al índice indicado. Si la lista está vacía, el índice es negativo o sobrepasa 
    el número de elementos, genera un error.
    Uso: recuperaElemento [10,20,30,40] 2 = 30
-}
recuperaElemento :: [a] -> Int -> a 
recuperaElemento [] x = error "La lista es vacía"
recuperaElemento (x:xs) 0 = x
recuperaElemento (x:xs) y  
                            | y < 0 = error " No hay indices negativos"
                            | y > (longitud (x:xs) -1) = error "El indice sobrepasa el número de elementos"
                            | otherwise = recuperaElemento (xs) (y-1)

{-Función rota
    Descripción: Ingresa una lista de números enteros y un número entero que representa la cantidad de posiciones que se desea 
    rotar la lista hacia la izquierda. Devuelve una nueva lista con los elementos rotados.
    Uso: rota [1,2,3,4] 2 = [3,4,1,2]
-}
rota :: [Int] -> Int -> [Int]
rota [] x = [] 
rota (x:xs) 0 = (x:xs)
rota (x:xs) y 
            | y > 0 = rota (xs ++ [x]) (y-1)
            | y < 0 = reversa (rota (reversa (x:xs)) (-y))

{-Función extranio
    Descripción: Ingresa un número entero (Int) y devuelve una lista de enteros generada recursivamente. Si el número es par, 
    agrega el número a la lista y continúa con su división entre 2. Si es impar, agrega el número y continúa con la operación 
    3x + 1. Los casos 0, 1 y -1 determinan el fin de la recursión.
    Uso: extranio 6 = [6,3,10,5,16,8,4,2,1]
-}
extranio :: Int -> [Int]
extranio x
    | x == 0 = []
    | x == 1 = [1]
    | x == -1 = [-1]
    | x `mod` 2 == 0 = x: extranio (divi x  2)
    | otherwise = x: extranio (suma (multi x 3) 1) 