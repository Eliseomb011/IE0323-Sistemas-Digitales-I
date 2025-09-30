/* ***********************************************************
                    Universidad de Costa Rica
                 Escuela de Ingenieria Electrica
                            IE0323
                   Circuitos Digitales 1

                          counter4.v

Autor: Pablo Avila <jose.avilalopez@ucr.ac.cr>
Fecha: 22/11/2021

Descripcion:
  Contiene el modulo de un contador sincronico de 4 bits,
	con linea de entrada de datos paralela y habilitador.
*********************************************************** */


/**
* Contador de 4 bits, sincronico, con habilitador y entrada de 
* datos paralela y salida de Ripple Carry Out (rco)
* Ademas, posee una entrada de 2 bits para elegir el modo de 
* funcionamiento del contador, de la siguiente forma:
*
* Modo    Descripcion
* 00 : Cuenta ascendente de 1 en 1. RC0 = 1 cuando Q = 15
* 01 : Cuenta descendente de 1 en 1. RC0 = 1 cuando Q = 0
* 10 : Cuenta descendente de 3 en 3. RC0 = 1 cuando Q = 2 | 1 | 0
* 11 : Carga de Datos Paralela. Permite inicializar el contador 
*      en una cuenta particular.
**/
module counter4(
	input wire clk, enb,
	input wire [1:0] modo,
	input wire [3:0] data, 
	output reg [3:0] Q,
	output reg rco
);

always @(posedge clk)
begin
	
	if (enb)
	begin
	
		case(modo)
			0: begin
				Q = Q + 1;
				 rco = &Q; 	// Operador de Reduccion rco = Q[0] & Q[1] & Q[2] & Q[3]
			end 
		
			1: begin 
				Q = Q - 1;
				rco = &(~Q); // Operador de Reduccion rco = ~Q[0] & ~Q[1] & ~Q[2] & ~Q[3]
				
			end
	
			2:begin
				Q = Q - 3;	
				if(Q <= 2) rco = 1;	
				else rco = 0;
			end
		
			3: begin
				Q = data;		// Inicializar mi contador con el valor de data.
			end
		
			default: begin
				Q = Q + 1;
				rco = &Q;
			end
		
		endcase
	end
	
end
 
endmodule
