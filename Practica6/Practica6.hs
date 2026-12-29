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

{-4.Funcion: recorrido
    Descripcion: devuelve una lista con los elementos de un árbol en inorden, preorden o postorden.
    Uso: recorrido ( AB 4 Vacio ( AB 3 Vacio ( AB 5 Vacio Vacio ) ) ) InOrden = [4,3,5]
         recorrido ( AB 4 Vacio ( AB 3 Vacio ( AB 5 Vacio Vacio ) ) ) PreOrden = [4,3,5]
         recorrido ( AB 4 Vacio ( AB 3 Vacio ( AB 5 Vacio Vacio ) ) ) PostOrden = [5,3,4]
-}
recorrido :: Arbol a -> Orden -> [a]
recorrido Vacio _ = []
recorrido (AB x izq der) InOrden = recorrido izq InOrden ++ [x] ++ recorrido der InOrden
recorrido (AB x izq der) PreOrden = [x] ++ recorrido izq PreOrden ++ recorrido der PreOrden
recorrido (AB x izq der) PostOrden = recorrido izq PostOrden ++ recorrido der PostOrden ++ [x]

{-5.Funcion: esBalanceado
    Descripcion: verifica si un árbol está balanceado.
    Uso: esBalanceado ( AB 1 ( AB 2 Vacio Vacio ) ( AB 3 Vacio Vacio ) ) = True
-}
esBalanceado :: Arbol a -> Bool
esBalanceado Vacio = True
esBalanceado (AB x izq der) = (niveles izq - niveles der == niveles der - niveles izq) && esBalanceado izq && esBalanceado der

{-6.Funcion: listaArbol
    Descripcion: recibe una lista de elementos cualesquiera y regresa un árbol binario de búsqueda, no necesariamente balanceado.
    Uso: listaArbol [5,3,7,1,9] = AB 5 (AB 3 (AB 1 Vacio Vacio) Vacio) (AB 7 Vacio (AB 9 Vacio Vacio))
-}
listaArbol :: [a] -> Arbol a
listaArbol [] = Vacio
listaArbol (x:xs) = AB x (listaArbol [y | y <- xs, y < x]) (listaArbol [y | y <- xs, y >= x])
