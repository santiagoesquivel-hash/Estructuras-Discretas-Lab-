import LineasMetrobus 
import Auxiliar

{-Función estacionesLinea
    Descripción: Ingresa una línea del Metrobús y devuelve un número entero que representa la cantidad de estaciones que contiene.
    Comprueba que la línea ingresada pertenezca a alguna de las líneas existentes (1, 2, 3 o 7). Si pertenece, cuenta sus 
    estaciones; de lo contrario, lanza un error indicando que la línea es inválida.
    Uso: estacionesLinea linea1 = 46
-}
estacionesLinea :: Linea -> Int 
estacionesLinea linea
  | existeLinea linea redMetrobus = contarEstaciones (estaciones linea)
  | otherwise = error "Línea inválida"

{-Función totalEstaciones
    Descripción: Devuelve un número entero que representa la cantidad total de estaciones que existen en la red del Metrobús.
    Obtiene la cantidad de estaciones de cada una de las cuatro líneas disponibles y suma sus resultados.
    Uso: totalEstaciones = 147 
-}
totalEstaciones :: Int 
totalEstaciones = estacionesLinea linea1 + estacionesLinea linea2 + estacionesLinea linea3 + estacionesLinea linea7 

{-Función transbordos
    Descripción: Ingresa dos líneas del Metrobús y devuelve una lista con las estaciones que comparten ambas líneas.
    Comprueba que las líneas sean diferentes y que las dos pertenezcan a la red del Metrobús. Si se cumplen ambas condiciones,
    obtiene las estaciones compartidas; de lo contrario, lanza un error indicando si se ingresó la misma línea dos veces o si
    una línea es inválida.
    Uso: transbordos linea1 linea2 = [Estacion "Nuevo Leon"]
-}
transbordos :: Linea -> Linea -> [Estacion]
transbordos l1 l2 
            | l1 == l2 = error "Ingreso dos veces la misma línea"
            | (existeLinea l1 redMetrobus) && (existeLinea l2 redMetrobus) = compartirEstacion (estaciones l1) (estaciones l2)
            | otherwise = error "Línea inválida"

{-Función existeEstacion
    Descripción: Ingresa una estación y una línea del Metrobús y devuelve una tupla que contiene un valor booleano y una lista
    de cadenas de texto. Comprueba si la estación pertenece a la línea ingresada. Si existe, devuelve True y una lista vacía;
    de lo contrario, devuelve False y una lista con información de las líneas que comparten dicha estación.
    Uso: existeEstacion (Estacion "Nuevo Leon") linea1 = (True,[]) 
-}
existeEstacion :: Estacion ->Linea -> (Bool,[String])
existeEstacion x linea = if (exisEstacion x (estaciones linea))
                            then (True,[])
                            else (False,comparten x linea redMetrobus)

{-Función agregaEstacion
    Descripción: Ingresa una estación y una línea del Metrobús y devuelve la línea con la estación agregada.
    Comprueba que la línea pertenezca a la red del Metrobús. Si existe, actualiza su lista de estaciones mediante la función
    agregar; de lo contrario, devuelve la línea original sin modificaciones.
    Uso: agregaEstacion (Estacion "") linea1 = linea 1 con la estación agregada
-}
agregaEstacion :: Estacion -> Linea -> Linea
agregaEstacion nueva linea 
                    | existeLinea linea redMetrobus = linea { estaciones = (agregar nueva (estaciones linea))} 
                    | otherwise = linea 

{-Función trayecto
    Descripción: Ingresa dos estaciones y una línea del Metrobús y devuelve una lista con las estaciones que forman el trayecto
    entre ambas. Comprueba que la línea pertenezca a la red y que las dos estaciones existan en ella; si no se cumplen estas
    condiciones, lanza un error indicando si la línea o alguna estación es inválida. Compara la posición de ambas estaciones
    mediante primero para obtener el recorrido con estacionesTrayecto en el orden correcto (invirtiendo la lista con reversa
    si el origen aparece después del destino).
    Uso: trayecto (Estacion "Viaducto") (Estacion "Amores") linea2 = [Estacion "Viaducto",Estacion "Amores"]
-}
trayecto :: Estacion -> Estacion -> Linea -> [Estacion]
trayecto e1 e2 linea
            | existeLinea linea redMetrobus == False = error "Ingreso una línea inválida"
            | checar == False = error "Ingreso una estación inválida"
            | pos1 <= pos2 = estacionesTrayecto e1 e2 (estaciones linea)
            | otherwise = estacionesTrayecto e1 e2 (reversa (estaciones linea))

           where checar = exisEstacion e1 (estaciones linea) && exisEstacion e2 (estaciones linea)
                 pos1 = primero e1 (estaciones linea)
                 pos2 = primero e2 (estaciones linea)

{-Función arbolTrayecto
    Descripción: Ingresa dos estaciones y una línea del Metrobús y devuelve un árbol binario que representa el trayecto entre
    ambas estaciones. Comprueba que la línea pertenezca a la red y que las dos estaciones existan en ella. Obtiene el trayecto
    mediante la función trayecto y lo divide en dos listas utilizando dividirEstaciones. Después construye el árbol utilizando
    la función listaArbol y obtiene su raíz mediante la función raiz. Si alguna de las condiciones no se cumple, lanza un error
    indicando si la línea o alguna estación es inválida.
    Uso: arbolTrayecto (Estacion "Tacubaya") (Estacion "Patriotismo") linea2 = AB (Estacion "De La Salle") 
    (AB (Estacion "Tacubaya") Vacio Vacio) (AB (Estacion "Patriotismo") Vacio (AB (Estacion "Parque Lira") Vacio Vacio))
-}
arbolTrayecto :: Estacion -> Estacion -> Linea -> Arbol Estacion
arbolTrayecto e1 e2 l1 
            | existeLinea l1 redMetrobus == False = error "Ingreso una Línea inválida"
            | (exisEstacion e1 (estaciones l1)) && (exisEstacion e2 (estaciones l1))
             = case dividirEstaciones (trayecto e1 e2 l1) ([],[]) of 
                    ([],[]) -> Vacio
                    ([x],[]) -> AB x Vacio Vacio
                    ([x],[y]) -> AB x (listaArbol [y]) Vacio  
                    (x:xs, y:ys) -> AB (raiz (x:xs)) (listaArbol xs) (listaArbol (y:ys))
            | otherwise = error "Ingreso una estación inválida"

{-Función estacionesTerminales
    Descripción: Ingresa un árbol binario de estaciones y devuelve una lista con las estaciones que se encuentran en sus
    nodos terminales (hojas). Si el árbol está vacío, devuelve una lista vacía. Si encuentra un nodo sin subárboles,
    agrega su estación a la lista. En caso contrario, busca recursivamente las estaciones terminales de ambos subárboles.
    Uso: estacionesTerminales (AB (Estacion "Tacubaya") Vacio Vacio) = [Estacion "Tacubaya"]
-}
estacionesTerminales :: Arbol Estacion -> [Estacion]
estacionesTerminales Vacio = []
estacionesTerminales (AB r Vacio Vacio) = [r]
estacionesTerminales (AB _ ti td) = estacionesTerminales ti ++ estacionesTerminales td

{-Función estacionesComun
    Descripción: Ingresa dos árboles binarios de estaciones y devuelve una lista con las estaciones que aparecen en ambos
    árboles. Compara la raíz del primer árbol con los elementos del segundo mediante la función buscar. Si encuentra la
    estación, la agrega a la lista. Después realiza la búsqueda recursivamente en los subárboles izquierdo y derecho del
    primer árbol. Si alguno de los árboles está vacío, devuelve una lista vacía.
    Uso: 
    a1 = AB (Estacion "Tacubaya") (AB (Estacion "Parque Lira") Vacio Vacio) (AB (Estacion "De La Salle") Vacio Vacio)
    a2 = AB (Estacion "De La Salle") (AB (Estacion "Patriotismo") Vacio Vacio) (AB (Estacion "Tacubaya") Vacio Vacio)
    estacionesComun a1 a2 = [Estacion "Tacubaya",Estacion "De La Salle"]
-}
estacionesComun :: Arbol Estacion -> Arbol Estacion -> [Estacion]
estacionesComun Vacio _ = []
estacionesComun _ Vacio = []
estacionesComun (AB r ti td) (AB x dx ix) 
                                        | buscar r (AB x dx ix) = r:(estacionesComun ti (AB x dx ix) ++  estacionesComun td (AB x dx ix))
                                        | otherwise = estacionesComun ti (AB x dx ix) ++  estacionesComun td (AB x dx ix)

{-Función perteneceTrayecto
    Descripción: Ingresa una estación y un árbol binario de estaciones y devuelve un valor booleano que indica si la estación
    pertenece al árbol. Utiliza la función buscar para comprobar si la estación ingresada se encuentra entre los nodos
    del árbol.
    Uso: 
    a1 = AB (Estacion "Tacubaya") (AB (Estacion "Parque Lira") Vacio Vacio) (AB (Estacion "De La Salle") Vacio Vacio)
    perteneceTrayecto (Estacion "Tacubaya") a1 = True 
-}
perteneceTrayecto :: Estacion -> Arbol Estacion -> Bool
perteneceTrayecto _ Vacio = False 
perteneceTrayecto x (AB r ti td) = buscar x (AB r ti td)