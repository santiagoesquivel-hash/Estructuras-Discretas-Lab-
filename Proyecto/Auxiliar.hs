module Auxiliar where

import LineasMetrobus 

contarEstaciones :: [Estacion] -> Int 
contarEstaciones [] = 0
contarEstaciones (x:xs) = 1 + contarEstaciones (xs)

compartirEstacion :: [Estacion] -> [Estacion] -> [Estacion]
compartirEstacion [] [] = []
compartirEstacion [] (x:xs) = []
compartirEstacion (x:xs) [] = []
compartirEstacion (x:xs) (y:ys) 
                    | exisEstacion x (y:ys) = x:(compartirEstacion xs ys)
                    | otherwise = compartirEstacion xs ys

exisEstacion :: Estacion -> [Estacion] -> Bool
exisEstacion _ [] = False
exisEstacion a (x:xs) = if (a == x)
                    then True
                    else exisEstacion a xs

comparten :: Estacion -> Linea -> RedMetrobus -> [String]
comparten _ _ [] = [] 
comparten x l1 (l:ls) 
                | l /= l1 && exisEstacion x (estaciones l) = (nombreLinea l):comparten x l1 ls
                | otherwise = comparten x l1 ls 

existeLinea :: Linea -> RedMetrobus -> Bool
existeLinea linea [] = False
existeLinea linea (l:ls) = if ((nombreLinea linea) == (nombreLinea l)) 
                                then True 
                                else existeLinea linea ls

agregar :: Estacion -> [Estacion] -> [Estacion]
agregar x [] = [x]
agregar x (y:ys) = x:(agregar x ys)

encadena :: Estacion -> [Estacion] -> [Estacion]
encadena _ [] = []
encadena a (x:xs) = if (a == x)
                        then [x]
                        else x:(encadena a xs)

estacionesTrayecto :: Estacion -> Estacion -> [Estacion] -> [Estacion]
estacionesTrayecto _ _ [] = [] 
estacionesTrayecto a b (x:xs) 
                        | a == b && a == x = [x]
                        | a == x = x:(encadena b xs)
                        | a /= x = estacionesTrayecto a b xs
                        | otherwise = [] 


dividirEstaciones :: [Estacion] -> ([Estacion],[Estacion]) -> ([Estacion],[Estacion]) 
dividirEstaciones [] (xs,ys)= (xs,ys)
dividirEstaciones [x] (xs,ys)= (xs ++ [x],ys)
dividirEstaciones (x:y:zs) (xs,ys)= dividirEstaciones zs ((x:xs),(y:ys)) 

raiz :: [Estacion] -> Estacion
raiz [] = error "no hay estacion"
raiz (x:xs) = x 

insertar :: Ord a => a -> Arbol a -> Arbol a
insertar a (Vacio) = (AB a Vacio Vacio)
insertar a (AB r ti td)
                    | a == r = AB r ti td  
                    | a < r = AB r (insertar a ti) td
                    | a > r = AB r ti (insertar a td) 

listaArbol :: Ord a => [a] -> Arbol a
listaArbol [x] = AB x Vacio Vacio 
listaArbol [] = Vacio 
listaArbol (x:xs) = 
                let arbolI = (AB x Vacio Vacio)
                    insertarlista [] arbol = arbol 
                    insertarlista (y:ys) arbol = insertarlista ys (insertar y arbol)   
                in 
                    insertarlista xs arbolI 

buscar :: Estacion -> Arbol Estacion -> Bool
buscar _ Vacio = False
buscar x (AB r ti td) 
                    | x == r = True 
                    | otherwise = (buscar x ti) || (buscar x td) 
