Algoritmo ejercicio5_funciones
	
    // 1. Definir variables
    Definir temperatura, tempMin, tempMax Como Real
    Definir pisoDeseado Como Entero
    
    // 2. Leer datos usando la función LeerDato
    temperatura <- LeerDato("Ingrese la temperatura actual: ")
    tempMin <- LeerDato("Ingrese la temperatura mínima aceptable: ")
    tempMax <- LeerDato("Ingrese la temperatura máxima aceptable: ")
    
    Escribir "Ingrese el piso deseado: "
    Leer pisoDeseado
    
    // 3. Mostrar resultado según la verificación
    MoverAscensor(temperatura, tempMin, tempMax, pisoDeseado)
	
FinAlgoritmo


// ---------- FUNCIONES ----------

// 1. Función para leer un dato real
Funcion valor <- LeerDato(mensaje)
    Definir valor Como Real
    Escribir mensaje
    Leer valor
FinFuncion


// 2. Función para verificar la temperatura
Funcion resultado <- TemperaturaAdecuada(temp, min, max)
    Definir resultado Como Logico
    Si temp >= min Y temp <= max Entonces
        resultado <- Verdadero
    SiNo
        resultado <- Falso
    FinSi
FinFuncion


// 3. Subproceso para mover el ascensor según la temperatura
SubProceso MoverAscensor(temp, min, max, piso)
    Si TemperaturaAdecuada(temp, min, max) Entonces
        Escribir "? Temperatura adecuada."
        Escribir "El ascensor se mueve al piso ", piso
    SiNo
        Escribir "?? La temperatura está fuera del rango permitido."
        Escribir "El ascensor no se moverá."
    FinSi
FinSubProceso
