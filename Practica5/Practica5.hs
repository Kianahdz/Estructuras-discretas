import Data.Char (toUpper)

{-1.Funcion: hollerBack
    Descripcion: toma una cadena en minúsculas y las devuelve en mayúsculas.
    Uso: hollerback haskell = HASKELL
-}
hollerBack :: String -> String
hollerBack [] = []
hollerBack (x:xs) = toUpper x : hollerBack xs

{-2.Funcion: decimalBinario
    Descripcion: toma un entero en decimal y regresa una lista de enteros en notación binaria.
    Uso: decimalBinario 10 = [1,0,1,0]
-}
decimalBinario :: Int -> [Int]
decimalBinario 0 = []
decimalBinario n = decimalBinario (n `div` 2) ++ [n `mod` 2]

{-3.Funcion: replica
    Descripcion: toma un entero x, un entero n y devuelve una lista que consta de n apariciones de x.
    Uso: replica 2 5 = [2,2,2,2,2]
-}
replica :: Int -> Int -> [Int]
replica _ 0 = []
replica x n = x : replica x (n - 1)

{-4.Funcion: recuperaElemento
    Descripcion: toma una lista y devuelve el elemeto del índice especificado en la lista.
    Uso: recuperaElemento [2,4,6] 1 = 4
-}
recuperaElemento :: [a] -> Int -> a
recuperaElemento (x:_) 0 = x
recuperaElemento (_:xs) n = recuperaElemento xs (n - 1)

{-5.Funcion: rota
    Descripcion: toma una lista y traslada el primer elemento de una lista xs al final. Se repite n veces usando la lista resultante.
    Uso; rota [1,2,3,4,5] 2 = [3,4,5,1,2]
-}
rota :: [a] -> Int -> [a]
rota xs 0 = xs
rota [] _ = []
rota (x:xs) n = rota (xs ++ [x]) (n - 1)

{-6.Funcion: extranio
    Descripcion: dado un entero positivo regresa una lista de elementos del mismo tipo aplicando el siguiente algoritmo:
        Toma como entrada un entero positivo N. Si N es par, el algoritmo lo divide
        sobre dos, y si N es impar, el algoritmo lo multiplica por tres y agrega uno. El
        algoritmo repite esto, hasta que N es uno. Su tarea es simular la ejecución
        del algoritmo para un valor dado de N.}
    Uso: extranio 13 = [13,40,20,10,5,16,8,4,2,1]
-}
extranio :: Int -> [Int]
extranio 1 = [1]
extranio n
    | even n = n : extranio (n `div` 2)
    | otherwise = n : extranio (3 * n + 1)