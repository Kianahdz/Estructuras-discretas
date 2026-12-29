import Auxiliar

{-1.Funcion: nVacios
    Descripcion: devuelve el total de nodos vacíos en un árbol.
    Uso: nVacios ((AB 4 (Vacio) (AB 3 Vacio Vacio))) = 3
-}
nVacios :: Arbol a -> Int
nVacios Vacio = 1
nVacios (AB _ izq der) = nVacios izq + nVacios der

{-2.Funcion: refleja
    Descripcion: hace que todos los subárboles izquierdos se vuelvan subárboles derechos y viceversa.
    Uso: refleja (AB 4 Vacio (AB 3 Vacio (AB 5 Vacio Vacio))) = (AB 4 (AB 3 (AB 5 Vacio Vacio) Vacio) Vacio)
-}
refleja :: Arbol a -> Arbol a
refleja Vacio = Vacio
refleja (AB x izq der) = AB x (refleja der) (refleja izq)

{-3.Funcion: maximo
    Descripcion: devuelve el elemento maximo de un árbol.
    Uso: maximo ( AB 9.0 ( AB 4.0 Vacio ( AB 5.0 Vacio ( AB 6.1 Vacio Vacio )) ) Vacio ) = 9.0
-}
maximo :: Arbol Float -> Float
maximo Vacio = 0.0
maximo (AB x izq der) = mayorque x (mayorque (maximo izq) (maximo der))