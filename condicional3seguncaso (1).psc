Funcion edad <- LeerEdad()
	Definir edad Como Entero
	Escribir "Por favor, ingresa tu edad: "
	Leer edad
FinFuncion


Funcion recomendacion <- RecomendarPelicula(edad Por Valor) 
	Definir recomendacion Como Cadena
	
	Si edad < 7 Entonces
		recomendacion = "?? Recomendación: Películas animadas y educativas."
	SiNo
		Si edad >= 7 Y edad <= 17 Entonces
			recomendacion = "?? Recomendación: Películas familiares, aventuras y comedias."
		SiNo
			Si edad >= 18 Y edad <= 30 Entonces
				recomendacion = "?? Recomendación: Acción, drama, comedia y ciencia ficción."
			SiNo
				Si edad >= 31 Entonces
					recomendacion = "?? Recomendación: Películas clásicas y dramas."
				FinSi
			FinSi
		FinSi
	FinSi
	
FinFuncion


Funcion MostrarMensaje(mensaje Por Valor)
	Escribir mensaje
FinFuncion

Algoritmo AsistenteCine
	Definir edad Como Entero
	Definir recomendacion Como Cadena
	
	Escribir "?? Bienvenido al Asistente Virtual del Cine ??"
	
	// Llamamos a las funciones
	edad = LeerEdad()
	recomendacion = RecomendarPelicula(edad)
	MostrarMensaje(recomendacion)
FinAlgoritmo
