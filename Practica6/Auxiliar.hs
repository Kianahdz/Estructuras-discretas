module Auxiliar where

{-Tipo de dato: Arbol
-}
data Arbol a = Vacio | AB a (Arbol a) (Arbol a) deriving (Eq, Ord, Show)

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