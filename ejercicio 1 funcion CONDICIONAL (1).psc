
Funcion piso <- LeerPiso()
    Escribir "Ingrese el piso al que desea ir (0 - 10): "
    Leer piso
FinFuncion

Funcion valido <- EsValido(piso)
    Si piso >= 0 Y piso <= 10 Entonces
        valido <- Verdadero
    SiNo
        valido <- Falso
    FinSi
FinFuncion

Funcion pisoNuevo <- MoverAscensor(pisoActual, pisoDestino)
    Escribir "Moviendo el ascensor del piso ", pisoActual, " al piso ", pisoDestino, "..."
    pisoNuevo <- pisoDestino
    Escribir "El ascensor ha llegado al piso ", pisoNuevo
FinFuncion

Proceso Ascensor
    Definir pisoActual, pisoDestino Como Entero
    Definir ok Como Logico
    
    pisoActual <- 0  // El ascensor comienza en planta baja
    Escribir "El ascensor está en el piso ", pisoActual
    
    pisoDestino <- LeerPiso()
    ok <- EsValido(pisoDestino)
    
    Si ok = Verdadero Entonces
        pisoActual <- MoverAscensor(pisoActual, pisoDestino)
    SiNo
        Escribir "ERROR: Piso inválido. Solo se permiten pisos entre 0 y 10."
    FinSi
FinProceso