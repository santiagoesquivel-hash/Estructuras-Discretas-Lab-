import LineasMetrobus 
import Auxiliar

estacionesLinea :: Linea -> Int 
estacionesLinea linea
  | (linea == linea1 || linea == linea2 || linea == linea3 || linea == linea7) = contarEstaciones (estaciones linea)
  | otherwise = 0

totalEstaciones :: Int 
totalEstaciones = estacionesLinea linea1 + estacionesLinea linea2 + estacionesLinea linea3 + estacionesLinea linea7 

transbordos :: Linea -> Linea -> [Estacion]
transbordos l1 l2 
            | (l1 /= l2) && (existeLinea l1 redMetrobus) && (existeLinea l2 redMetrobus) = compartirEstacion (estaciones l1) (estaciones l2)
            | otherwise = []

existeEstacion :: Estacion ->Linea -> (Bool,[String])
existeEstacion x linea = if (exisEstacion x (estaciones linea))
                            then (True,[])
                            else (False,comparten x linea redMetrobus)

agregaEstacion :: Estacion -> Linea -> Linea
agregaEstacion nueva linea 
                    | existeLinea linea redMetrobus = linea { estaciones = (agregar nueva (estaciones linea))} 
                    | otherwise = linea 

trayecto :: Estacion -> Estacion -> Linea -> [Estacion]
trayecto e1 e2 linea
            | exisEstacion e1 (estaciones linea) && exisEstacion e2 (estaciones linea) = (estacionesTrayecto e1 e2 (estaciones linea))
            | otherwise = []

arbolTrayecto :: Estacion -> Estacion -> Linea -> Arbol Estacion
arbolTrayecto e1 e2 l1 
            | ((existeLinea l1 redMetrobus) && (exisEstacion e1 (estaciones l1)) && (exisEstacion e2 (estaciones l1)))
             = let (x:xs,y:ys) = dividirEstaciones (trayecto e1 e2 l1) ([],[])
              in case xs of 
                    [] -> Vacio 
                    (z:zs) -> AB (raiz (x:xs)) (listaArbol xs) (listaArbol (y:ys))
            | otherwise = Vacio 

estacionesTerminales :: Arbol Estacion -> [Estacion]
estacionesTerminales Vacio = []
estacionesTerminales (AB r Vacio Vacio) = [r]
estacionesTerminales (AB _ ti td) = estacionesTerminales ti ++ estacionesTerminales td

estacionesComun :: Arbol Estacion -> Arbol Estacion -> [Estacion]
estacionesComun Vacio _ = []
estacionesComun _ Vacio = []
estacionesComun (AB r ti td) (AB x dx ix) 
                                        | buscar r (AB x dx ix) = r:(estacionesComun ti (AB x dx ix) ++  estacionesComun td (AB x dx ix))
                                        | otherwise = estacionesComun ti (AB x dx ix) ++  estacionesComun td (AB x dx ix)

perteneceTrayecto :: Estacion -> Arbol Estacion -> Bool
perteneceTrayecto x (AB r ti td) = buscar x (AB r ti td)