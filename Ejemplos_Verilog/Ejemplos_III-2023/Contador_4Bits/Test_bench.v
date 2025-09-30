/* ***********************************************************
                    Universidad de Costa Rica
                 Escuela de Ingenieria Electrica
                            IE0323
                   Circuitos Digitales 1

                          Test_bench.v

Autor: Pablo Avila <jose.avilalopez@ucr.ac.cr>
Fecha: 22/11/2021

Descripcion:
  Contiene el modulo de un banco de pruebas (testbench) para
  probar el correcto funcionamiento de un contador sincronico
  de 4 bits.
*********************************************************** */

module Test_bench(
	output reg clk, enb,
	output reg [1:0] modo,
	output reg [3:0] data,
	input wire [3:0] Q,
	input wire rco
	);
	
	//Defino el reloj 
	initial clk = 0; 
	always #1 clk = ~clk;

	
	initial
	begin

		$dumpfile("count4.vcd");
		$dumpvars;

		//Prubas para el contador de 4 bits

	 // Prueba 1 - Cuenta Ascendente 
	  modo=3;
		#3 enb  = 0;
		#5 enb  = 1;
		#4 data = 0;
		#3 modo = 0;
		#36 enb = 0;
	
	 // Prueba 2 - Cuenta Descendente
		modo    = 3;
		#5 enb  = 1;
		#4 data = 15;
		#3 modo = 1;
		#36 enb = 0;
	
	 // Prueba 3 - Cuenta descendente de 3 en 3 
		modo    = 3;
		#5 enb  = 1;
		#4 data = 15;
		#3 modo = 2;
		#36 enb = 0;		
		
	 // Prueba 4 - Carga paralela		
		modo    = 3;
		#5 enb  = 1;		
		#4 data = 10;
		#10 enb = 0;
		data    = 7;
		#3 enb  = 1;
		#40 enb = 0;
		
		#10 $finish;
		
	end 

endmodule
