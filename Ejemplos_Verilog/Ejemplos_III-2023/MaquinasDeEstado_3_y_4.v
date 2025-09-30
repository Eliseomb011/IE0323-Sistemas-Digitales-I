/* ***********************************************************
                    Universidad de Costa Rica
                 Escuela de Ingenieria Electrica
                             IE0323
                     Circuitos Digitales 1

                   MaquinasDeEstado_3_y_4.v

Autor: Pablo Avila <jose.avilalopez@ucr.ac.cr>
Fecha: 29/11/2021

Descripcion:
  Contiene un modulo que describe una maquina de estados 
  clase 3 y otro modulo que describe una maquina de estados
  clase 4.
*********************************************************** */

/**
* Maquina Clase 3 (Maquina de Moore) y Maquina CLase 4 (Maquina de Mealey)
**/
module MaquinaClase3_y_4(
              input wire clk, 
              input wire rst,
              input wire P1, LB, LA, 
              output wire Z1, Z2);

	reg [1:0] estado_presente, proximo_estado;

	// Asignacion de Estados
	parameter a = 2'b01;
	parameter b = 2'b11;
	parameter c = 2'b10;

	// Memoria de Estados
	always @(posedge clk, posedge rst)
	begin
		if(rst) estado_presente <= a;
		else 	  estado_presente <= proximo_estado;
	end

	// Logica de calculo de proximo estado
	always @(*)
	begin
		case (estado_presente)
			a:
			begin
				if(P1) proximo_estado = b;
				else proximo_estado = a;
			end

			b:
			begin
				if(LB) proximo_estado = c;
				else proximo_estado = b;
			end

			c:		
			begin
//				case ({P1, LA})
//					2'b00: proximo_estado = c;
//					2'b01: proximo_estado = a;
//					2'b10: proximo_estado = b;
//					2'b11: proximo_estado = b;
//				endcase
				casez ({P1, LA})
					2'b00: proximo_estado = c;
					2'b01: proximo_estado = a;
					2'b1?: proximo_estado = b;
				endcase

			end
		endcase
	end


	// Logica de calculo de Salidas

	// Maquina Clase 3 (Maquina de Moore) 
//	assign Z1 = (estado_presente == b) ? 1 : 0;
//	assign Z2 = estado_presente == c;

	// Maquina CLase 4 (Maquina de Mealey)
	assign Z1 = estado_presente == b | ((estado_presente == c) & P1);
	assign Z2 = estado_presente == c | ((estado_presente == b) & ~LB);
endmodule

























