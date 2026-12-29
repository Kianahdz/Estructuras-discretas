# Práctica 6
### Objetivo

Entender la recursión en árboles, aprender a representar visualmente árboles binarios en archivos markdown y reforzar la creación de distintos tipos de datos.

### Tiempo
Aproximadamente 6 horas repartidas en dos días.

### Ejercicio favorito
Mi ejercicio favorito fue nVacios ya que fue el más sencillo de todos y no tuve que implementar ninguna función auxiliar.

### Sintaxis. Representación de árboles


Árbol A: `AB 9 (AB 2 Vacio (AB 5 Vacio Vacio)) (AB 14 (AB 11 Vacio Vacio) Vacio)`

Este árbol tiene **4 niveles**

```mermaid
graph TB
    R9((9))
    L2((2))
    R14((14))
    R5((5))
    L11((11))
    V1((Vacio))
    V2((Vacio))
    V3((Vacio))
    V4((Vacio))

    R9 --> L2
    R9 --> R14
    L2 --> V1
    L2 --> R5
    R5 --> V2
    R5 --> V3
    R14 --> L11
    R14 --> V4
    L11 --> V5((Vacio))
    L11 --> V6((Vacio))
```


Árbol B: `AB 10 (AB 6 (AB 3 Vacio Vacio) (AB 8 Vacio Vacio)) (AB 16 Vacio (AB 20 Vacio Vacio))`

Este árbol tiene **4 niveles**.

```mermaid
graph TB
    R10((10))
    L6((6))
    R16((16))
    L3((3))
    R8((8))
    R20((20))
    V1((Vacio))
    V2((Vacio))
    V3((Vacio))
    V4((Vacio))
    V5((Vacio))

    R10 --> L6
    R10 --> R16
    L6 --> L3
    L6 --> R8
    L3 --> V1
    L3 --> V2
    R8 --> V3
    R8 --> V4
    R16 --> V5
    R16 --> R20
    R20 --> V6((Vacio))
    R20 --> V7((Vacio))
```


Árbol 1: `AB 4 Vacio (AB 3 Vacio (AB 5 Vacio Vacio))`

```mermaid
graph TB
    N4((4))
    V1((Vacio))
    N3((3))
    V2((Vacio))
    N5((5))
    V3((Vacio))
    V4((Vacio))

    N4 --> V1
    N4 --> N3
    N3 --> V2
    N3 --> N5
    N5 --> V3
    N5 --> V4
```


Árbol 2: `AB 3 (AB 7 (AB 12 Vacio Vacio) Vacio) (AB 6 (AB 11 Vacio Vacio) (AB 10 Vacio Vacio))`

```mermaid
graph TB
    A3((3))
    A7((7))
    A12((12))
    A6((6))
    A11((11))
    A10((10))

    V1((Vacio))
    V2((Vacio))
    V3((Vacio))
    V4((Vacio))
    V5((Vacio))
    V6((Vacio))
    V7((Vacio))

    A3 --> A7
    A3 --> A6
    A7 --> A12
    A7 --> V1
    A12 --> V2
    A12 --> V3
    A6 --> A11
    A6 --> A10
    A11 --> V4
    A11 --> V5
    A10 --> V6
    A10 --> V7
```



Árbol 3: `AB 8 (AB 6 (AB 1 Vacio (AB 4 (AB 2 Vacio Vacio) Vacio)) (AB 7 Vacio Vacio)) (AB 15 Vacio Vacio)`

```mermaid
graph TB
    B8((8))
    B6((6))
    B1((1))
    B4((4))
    B2((2))
    B7((7))
    B15((15))

    V8((Vacio))
    V9((Vacio))
    V10((Vacio))
    V11((Vacio))
    V12((Vacio))
    V13((Vacio))
    V14((Vacio))
    V15((Vacio))

    B8 --> B6
    B8 --> B15
    B6 --> B1
    B6 --> B7
    B1 --> V8
    B1 --> B4
    B4 --> B2
    B4 --> V9
    B2 --> V10
    B2 --> V11
    B7 --> V12
    B7 --> V13
    B15 --> V14
    B15 --> V15
```

### 7. Preguntas
- De acuerdo con el ejemplo de la función folfl o foldr, ¿el árbol resultante es un BST balanceado?
  Ninguno garantiza que el árbol sea un BST balanceado, más bien depende de la función que se utilice y del orden de los elementos.

- De manera conceptual, ¿cuál sería la idea para que foldr o folfl nos ayude a insertar BST balanceados?
   La idea sería utilizar el acumulador como una estructura que se mantenga balanceada después de cada paso o utilizando una función auxiliar. 

- ¿Cuáles son las ventajas que tienen las funciones foldl sobre foldr?
  Foldl acumula el resulado de izquierda a derecha y puede usar tail recursion, es útil con operaciones acumulativas.

- ¿Cuáles son las ventajas que tienen las funciones foldr sobre foldl?
  Foldr recorre las listas desde la cola, por lo que puede detenerse antes de recorrerla por completo si la función no necesita información del resto de la lista.
