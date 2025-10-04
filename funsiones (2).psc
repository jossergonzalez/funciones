Funcion imprimir_nombre(dato)
    Escribir "Hola usuario: ", dato
FinFuncion

Funcion nombre_cliente <- tomar_nombre()
    Definir nombre_cliente Como Cadena
    Escribir "Escriba el nombre:"
    Leer nombre_cliente
    imprimir_nombre(nombre_cliente)
    
FinFuncion

Funcion apellido_cliente <- tomar_apellido()
    Definir apellido_cliente Como Cadena
    Escribir "Escriba el apellido:"
    Leer apellido_cliente
    imprimir_nombre(apellido_cliente)  
	
    
FinFuncion

// Codigo principal
Algoritmo saludo
    Definir nombre_cliente Como Cadena
    Definir apellido_cliente Como Cadena
	
    apellido_cliente <- tomar_apellido()
    nombre_cliente <- tomar_nombre()
    
    Escribir "Nombre completo ", nombre_cliente, " ", apellido_cliente
FinAlgoritmo


