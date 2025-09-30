/* ***********************************************************
                    Universidad de Costa Rica
                 Escuela de Ingenieria Electrica
                             IE0323
                     Circuitos Digitales 1

                           FlipFLops.v

Autor: Pablo Avila <jose.avilalopez@ucr.ac.cr>
Fecha: 29/11/2021

Descripcion:
  Distintos tipos de flip-flops, registros y latches.

*********************************************************** */

/// Doxygen: Herramienta para generar documentacion a partir del codigo fuente de manera automatica.


/**
* Flip Flop D disparado por flanco creciente
**/
module FLipFLop_D(
              input wire D, 
              input wire clk, 
              output reg Q, Q_neg);

	always @(posedge clk) 
	begin
		Q <= D;
		Q_neg <= ~D;
	end

endmodule


/**
* Registro de 4 bits tipo D transparente disparado por flanco creciente
* Construido de manera conductual
**/
module Registro_D_conductual(
              input wire [3:0] D, 
              input wire clk, 
              output reg [3:0] Q, Q_neg);

	always @ (posedge clk) 
	begin
		Q <= D;
		Q_neg <= ~D;
	end
endmodule


/**
* Registro de 4 bits tipo D transparente disparado por flanco creciente
* Construido de manera estructural
**/
module Registro_D_estructural(
              input wire [3:0] D, 
              input wire clk, 
              output wire [3:0] Q, Q_neg);

FLipFLop_D bit_0(.D(D[0]), .clk(clk), .Q(Q[0]), .Q_neg(Q_neg[0]));
FLipFLop_D bit_1(.D(D[1]), .clk(clk), .Q(Q[1]), .Q_neg(Q_neg[1]));
FLipFLop_D bit_2(.D(D[2]), .clk(clk), .Q(Q[2]), .Q_neg(Q_neg[2]));
FLipFLop_D bit_3(.D(D[3]), .clk(clk), .Q(Q[3]), .Q_neg(Q_neg[3]));
endmodule

/**
* Registro de 4 bits tipo D transparente disparado por flanco creciente
* con reset asincronico disparado por flanco creciente
**/
module Registro_D_asinc(
              input wire [3:0] D, 
              input wire clk,
              input wire reset, 
              output reg [3:0] Q);

	always @(posedge clk, posedge reset) 
	begin
		if (reset) Q <= 4'b0;
		else Q <= D;
	end
endmodule


/**
* Registro de 4 bits tipo D transparente disparado por flanco creciente
* con reset asincronico disparado por flanco decreciente, activo en estado bajo
**/
module Registro_D_asinc_dec(
              input wire [3:0] D, 
              input wire clk,
              input wire reset, 
              output reg [3:0] Q);

	always @(posedge clk, negedge reset) 
	begin		
		if (!reset) Q <= 4'b0;
		else Q <= D;
	end
endmodule


/**
* Registro de 4 bits tipo D transparente disparado por flanco creciente
* con reset sincronico activo en estado alto.
**/
module Registro_D_sinc(
              input wire [3:0] D, 
              input wire clk,
              input wire reset, 
              output reg [3:0] Q);

	always @(posedge clk) 
	begin		
		if (reset) Q<= 4'b0;
		else Q<= D;
	end
endmodule


/**
* Registro de 4 bits tipo T disparado por flanco creciente
* con reset sincronico activo en estado bajo.
**/
module Registro_t_sinc_dec(
              input wire [3:0] T, 
              input wire clk,
              input wire reset, 
              output reg [3:0] Q);

	always @(posedge clk) 
	begin		
		if (!reset) Q <= 4'b0;
		else if (T) Q <= ~Q;
		else Q <= Q;
	end
endmodule


/**
* Registro de 4 bits tipo D transparente disparado por flanco creciente
* con reset asincronico disparado por flanco creciente y enable sincronico
**/
module Registro_D_sinc_en(
              input wire [3:0] D, 
              input wire clk,
              input wire reset, 
              input wire enable,
              output reg [3:0] Q);

	always @(posedge clk, posedge reset) 
	begin		
		if (reset) Q <= 4'b0;
		else if(enable) Q <= D;
		else Q <= Q;
	end
endmodule


/**
* Registro desplazante
**/
module Registro_Desplazante( 
              input wire clk,
              input wire D,
              output reg S);

	reg Q1, Q2, Q3;
	
	initial 
	begin
		Q1 = 0;
		Q2 = 0;
		Q3 = 0;
		S  = 0;
	end

	always @(posedge clk) 
	begin		
		Q1 <= D;
		Q2 <= Q1;
		Q3 <= Q2;
		S  <= Q3;
	end
endmodule


/**
* Latch D
**/
module Latch_D(
              input wire enable, 
              input wire D,
              output reg Q);

	always @(enable, D) 
	begin		
		if(enable) Q <= D;
		else Q <= Q;
	end
endmodule


















