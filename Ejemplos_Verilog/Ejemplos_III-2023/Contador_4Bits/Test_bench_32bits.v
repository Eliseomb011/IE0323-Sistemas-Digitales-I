/* ***********************************************************
                    Universidad de Costa Rica
                 Escuela de Ingenieria Electrica
                            IE0323
                   Circuitos Digitales 1

                       Test_bench_32bits.v

Autor: Pablo Avila <jose.avilalopez@ucr.ac.cr>
Fecha: 22/11/2021

Descripcion:
  Contiene el modulo de un banco de pruebas (testbench) para
  probar el correcto funcionamiento de un contador sincronico
  de 32 bits construido de forma estructural a partir de 
  contadores de 4 bits.
*********************************************************** */

module Test_bench_32bits(
	output reg clk, 
	output reg  enb,
	output reg [1:0] modo,
	output reg [31:0] data,
	input wire [31:0] Q,
	input wire rco
	);
	
	//Defino el reloj 
	initial clk=0; 
	always #1 clk = ~clk;

	initial
	begin

		$dumpfile("count32.vcd");
		$dumpvars;

		//Prubas para el contador de 32 bits

	 // Prueba 1 - Cuenta Ascendente 
	  modo=3;
		#3 enb =0;
		#5 enb=1;
		#4 data=0;
		#3 modo=0;
		#10000 enb=0;
	
	 // Prueba 2 - Cuenta Descendente
		#20 modo =3;
		#5 enb =1;
		#4 data =9876543;
		#3 modo = 1;
		#10000 enb=0;
	
	 // Prueba 3 - Cuenta descendente de 3 en 3 
		#20 modo =3;
		#5 enb =1;
		#4 data =123456789;
		#3 modo = 2;
		#10000 enb=0;		
	 
	 // Prueba 4 - Carga paralela		
		#20 modo = 3;
		#5 enb =1;		
		#4 data= 123456789;
		#1000 data = 1876543210;
		#1000 enb =1;
		#40 enb=0;
		
		
		#10 $finish;
		
	end 

endmodule
