Algoritmo ejercicio4_funciones
	
    Definir temperatura Como Real
    
    // Programa principal
    temperatura <- LeerTemperatura()
    
    MostrarResultado(temperatura)
	
FinAlgoritmo


// 1. Función para leer la temperatura
Funcion t <- LeerTemperatura()
    Definir t Como Real
    Escribir "Ingresa la temperatura actual (°C): "
    Leer t
FinFuncion


// 2. Función para verificar si es adecuada
Funcion resultado <- EsAdecuada(temp)
    Definir temperatura Como Real
    Definir resultado Como Logico
    
    Si temp >= 18 Y temp <= 25 Entonces
        resultado <- Verdadero
    SiNo
        resultado <- Falso
    FinSi
FinFuncion


// 3. Función para mostrar el resultado
Funcion MostrarResultado(temp)
    Definir temperatura Como Real
    
    Si EsAdecuada(temp) Entonces
        Escribir "La temperatura es adecuada."
    SiNo
        Escribir "La temperatura está fuera del rango deseado."
    FinSi
FinFuncion
