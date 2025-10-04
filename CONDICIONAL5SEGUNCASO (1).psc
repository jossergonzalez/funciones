

Funcion costoPlato <- SeleccionarPlato()
	Definir plato Como Entero
	Definir costoPlato Como Real
	
	Escribir "Seleccione un plato:"
	Escribir "1. Pollo ($15000)"
	Escribir "2. Carne ($20000)"
	Escribir "3. Pescado ($18000)"
	Leer plato
	
	Segun plato Hacer
		1: costoPlato <- 15000
		2: costoPlato <- 20000
		3: costoPlato <- 18000
		De Otro Modo: 
			Escribir "Plato no válido."
			costoPlato <- 0
	FinSegun
FinFuncion


Funcion costoBebida <- SeleccionarBebida()
	Definir bebida Como Entero
	Definir costoBebida Como Real
	
	Escribir "Seleccione una bebida:"
	Escribir "1. Gaseosa ($3000)"
	Escribir "2. Jugo ($4000)"
	Escribir "3. Agua ($2000)"
	Leer bebida
	
	Segun bebida Hacer
		1: costoBebida <- 3000
		2: costoBebida <- 4000
		3: costoBebida <- 2000
		De Otro Modo:
			Escribir "Bebida no válida."
			costoBebida <- 0
	FinSegun
FinFuncion


Funcion totalConDescuento <- CalcularPago(total Por Valor, pago Por Valor)
	Definir descuento, totalConDescuento Como Real
	
	Segun pago Hacer
		"efectivo": descuento <- total * 0.10
		"tarjeta": descuento <- total * 0.05
		"cheque": descuento <- 0
		De Otro Modo: descuento <- 0
	FinSegun
	
	totalConDescuento = total - descuento
FinFuncion
Algoritmo MenuRestaurante
	Definir costoPlato, costoBebida, total Como Real
	Definir pago Como Cadena
	
	Escribir "??? Bienvenido al Restaurante ???"
	
	// Llamar funciones
	costoPlato = SeleccionarPlato()
	costoBebida = SeleccionarBebida()
	
	total = costoPlato + costoBebida
	
	Escribir "Seleccione método de pago (efectivo, tarjeta, cheque): "
	Leer pago
	
	total = CalcularPago(total, pago)
	
	Escribir "?? El costo total con descuento es: $", total
FinAlgoritmo
