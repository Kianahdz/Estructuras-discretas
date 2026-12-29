module Auxiliar where

-- Tipo de dato: Arbol

data Arbol a = Vacio | AB a (Arbol a) (Arbol a) deriving (Eq, Ord, Show)

-- Tipo de dato: Orden

data Orden = InOrden | PreOrden | PostOrden deriving (Eq, Show)

{-  Funcion: mayor
    Descripcion: determina si un elemento es mayor que otro.
    Uso: mayor 3 5 = False
-}
mayor :: Float -> Float -> Bool
mayor x y = x > y

{-  Funcion: mayorque
    Descripcion: devuelve el mayor de dos elementos.
    Uso: mayorque 3 5 = 5
-}
mayorque :: Float -> Float -> Float
mayorque x y = if mayor x y then x else y

{-  Funcion: mayorEnteroque
    Descripcion: devuelve el mayor de dos números enteros.
-}
mayorEnteroque :: Int -> Int -> Int
mayorEnteroque x y = if x > y then x else y

{-  Funcion: niveles
    Descripcion: devuelve el número de niveles de un árbol.
    Uso: niveles ( AB 4 Vacio ( AB 3 Vacio ( AB 5 Vacio Vacio ) ) ) = 3
-}
niveles :: Arbol a -> Int
niveles Vacio = 0
niveles (AB x izq der) = 1 + mayorEnteroque (niveles izq) (niveles der)