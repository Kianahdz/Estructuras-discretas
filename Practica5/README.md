# Práctica 5
### Objetivo de la práctica
Practicar la recursión y aprender cómo realizar pruebas a nuestro código.
### Tiempo requerido
Tardé aproximadamente 5 horas en terminar toda la práctica.

### Actividad 7

- ¿Cuál es la recursión de cola (tail recursion)?
    Se define como una función recursiva en donde la última llamada recursiva es la última instrucción que ejecuta la función hasta llegar al caso base. Pueden ser optimizadas por el compilador y este para automáticamente all llegar al caso base definido.

- ¿Cuál es la relación entre las funciones de orden superior foldr y foldl con este tipo de recursión?
    Foldl procesa una lista de izquiera a derecha y guarda los resultados en cada paso, mientras que foldr asocia la operación hacia la derecha (derecha a izquierda). Por su definición y el recorrido que toman folfl sí puede ser considerado como tail recursive, foldr no.