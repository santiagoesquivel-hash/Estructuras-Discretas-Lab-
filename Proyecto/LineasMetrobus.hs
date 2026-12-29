module LineasMetrobus where

-- Representa una estación.
data Estacion = Estacion String deriving (Eq, Ord, Show)

-- Representa los colores de las líneas.
data Color
  = Rojo
  | Morado
  | Verde
  | VerdeOscuro
  deriving (Eq, Show)

-- Representa una línea y sus estaciones.
data Linea = Linea
  { idLinea     :: Int
  , nombreLinea :: String
  , colorLinea  :: Color
  , estaciones  :: [Estacion]
  } deriving (Eq, Show)

-- Representa un árbol binario genérico.
data Arbol a = Vacio | AB a (Arbol a) (Arbol a) deriving (Eq, Show)

-- Representa la red completa del proyecto.
type RedMetrobus = [Linea]

-- =========================================================================
-- DEFINICIÓN DE LAS 4 LÍNEAS DEL METROBÚS
-- =========================================================================

-- Linea 1 (Rojo): Indios Verdes - El Caminero
linea1 :: Linea
linea1 = Linea
  { idLinea     = 1
  , nombreLinea = "Linea 1"
  , colorLinea  = Rojo
  , estaciones  =
      [ Estacion "Indios Verdes"
      , Estacion "Deportivo 18 de Marzo"
      , Estacion "Euzkaro"
      , Estacion "Potrero"
      , Estacion "La Raza"
      , Estacion "Circuito"
      , Estacion "San Simon"
      , Estacion "Manuel Gonzalez"
      , Estacion "Buenavista"
      , Estacion "El Chopo"
      , Estacion "Revolucion"
      , Estacion "Plaza de la Republica"
      , Estacion "Reforma"
      , Estacion "Hamburgo"
      , Estacion "Insurgentes"
      , Estacion "Durango"
      , Estacion "Alvaro Obregon"
      , Estacion "Sonora"
      , Estacion "Campeche"
      , Estacion "Chilpancingo"
      , Estacion "Nuevo Leon"
      , Estacion "La Piedad"
      , Estacion "Poliforum"
      , Estacion "Napoles"
      , Estacion "Colonia del Valle"
      , Estacion "Ciudad de los Deportes"
      , Estacion "Parque Hundido"
      , Estacion "Felix Cuevas"
      , Estacion "Rio Churubusco"
      , Estacion "Teatro Insurgentes"
      , Estacion "Jose Maria Velasco"
      , Estacion "Francia"
      , Estacion "Olivo"
      , Estacion "Altavista"
      , Estacion "La Bombilla"
      , Estacion "Dr. Galvez"
      , Estacion "Ciudad Universitaria"
      , Estacion "Centro Cultural Universitario"
      , Estacion "Perisur"
      , Estacion "Villa Olimpica"
      , Estacion "Corregidora"
      , Estacion "Ayuntamiento"
      , Estacion "Fuentes Brotantes"
      , Estacion "Santa Ursula"
      , Estacion "La Joya"
      , Estacion "El Caminero"
      , Estacion "KNS K.Neck"
      ]
  }

-- Linea 2 (Morado): Tacubaya - Tepalcates
linea2 :: Linea
linea2 = Linea
  { idLinea     = 2
  , nombreLinea = "Linea 2"
  , colorLinea  = Morado
  , estaciones  =
      [ Estacion "Tacubaya"
      , Estacion "Parque Lira"
      , Estacion "De La Salle"
      , Estacion "Patriotismo"
      , Estacion "Escandon"
      , Estacion "Nuevo Leon"
      , Estacion "Viaducto"
      , Estacion "Amores"
      , Estacion "Etiopia"
      , Estacion "Dr. Vertiz"
      , Estacion "Centro Scop"
      , Estacion "Alamos"
      , Estacion "Xola"
      , Estacion "Las Americas"
      , Estacion "Andres Molina"
      , Estacion "La Viga"
      , Estacion "Coyuya"
      , Estacion "Canela"
      , Estacion "Tlacotal"
      , Estacion "Goma"
      , Estacion "Iztacalco"
      , Estacion "UPIICSA"
      , Estacion "El Rodeo"
      , Estacion "Rio Tecolutla"
      , Estacion "Rio Mayo"
      , Estacion "Rojo Gomez"
      , Estacion "Del Moral"
      , Estacion "Leyes de Reforma"
      , Estacion "CCH Oriente"
      , Estacion "Constitucion de Apatzingan"
      , Estacion "Canal de San Juan"
      , Estacion "General Antonio de Leon"
      , Estacion "Nicolas Bravo"
      , Estacion "Tepalcates"
      ]
  }

-- Linea 3 (Verde): Tenayuca - Pueblo Santa Cruz Atoyac
linea3 :: Linea
linea3 = Linea
  { idLinea     = 3
  , nombreLinea = "Linea 3"
  , colorLinea  = Verde
  , estaciones  =
      [ Estacion "Tenayuca"
      , Estacion "San Jose de la Escalera"
      , Estacion "Progreso Nacional"
      , Estacion "Tres Anegas"
      , Estacion "Jupiter"
      , Estacion "La Patera"
      , Estacion "Poniente 146"
      , Estacion "Montevideo"
      , Estacion "Poniente 134"
      , Estacion "Poniente 128"
      , Estacion "Magdalena de las Salinas"
      , Estacion "Coltongo"
      , Estacion "Cuitlahuac"
      , Estacion "Heroe de Nacozari"
      , Estacion "Hospital La Raza"
      , Estacion "Circuito"
      , Estacion "Tolnahuac"
      , Estacion "Tlatelolco"
      , Estacion "Ricardo Flores Magon"
      , Estacion "Guerrero"
      , Estacion "Buenavista"
      , Estacion "Mina"
      , Estacion "Hidalgo"
      , Estacion "Juarez"
      , Estacion "Balderas"
      , Estacion "Cuauhtemoc"
      , Estacion "Jardin Pushkin"
      , Estacion "Hospital General"
      , Estacion "Dr. Marquez"
      , Estacion "Centro Medico"
      , Estacion "Obrero Mundial"
      , Estacion "Etiopia"
      , Estacion "Luz Savinion"
      , Estacion "Eugenia"
      , Estacion "Division del Norte"
      , Estacion "Miguel Laurent"
      , Estacion "Zapata"
      , Estacion "Pueblo Santa Cruz Atoyac"
      ]
  }

-- Linea 7 (Verde Oscuro): Indios Verdes - Campo Marte
linea7 :: Linea
linea7 = Linea
  { idLinea     = 7
  , nombreLinea = "Linea 7"
  , colorLinea  = VerdeOscuro
  , estaciones  =
      [ Estacion "Indios Verdes"
      , Estacion "Hospital Infantil La Villa"
      , Estacion "De los Misterios"
      , Estacion "Gustavo A. Madero"
      , Estacion "Deportivo 18 de Marzo"
      , Estacion "Euzkaro"
      , Estacion "Potrero"
      , Estacion "La Raza"
      , Estacion "Circuito"
      , Estacion "San Simon"
      , Estacion "Manuel Gonzalez"
      , Estacion "Tlatelolco"
      , Estacion "Ricardo Flores Magon"
      , Estacion "Guerrero"
      , Estacion "Garibaldi"
      , Estacion "El Caballito"
      , Estacion "Hidalgo"
      , Estacion "Glorieta de Colon"
      , Estacion "Paris"
      , Estacion "Reforma"
      , Estacion "Hamburgo"
      , Estacion "La Palma"
      , Estacion "El Angel"
      , Estacion "La Diana"
      , Estacion "Chapultepec"
      , Estacion "Gandhi"
      , Estacion "Antropologia"
      , Estacion "Auditorio"
      , Estacion "Campo Marte"
      ]
  }

-- Red completa con las cuatro lineas del proyecto.
redMetrobus :: RedMetrobus
redMetrobus = [linea1, linea2, linea3, linea7]