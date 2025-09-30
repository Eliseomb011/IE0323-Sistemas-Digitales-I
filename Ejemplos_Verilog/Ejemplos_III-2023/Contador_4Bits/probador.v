/* ***********************************************************
                    Universidad de Costa Rica
                 Escuela de Ingenieria Electrica
                            IE0323
                   Circuitos Digitales 1

                          probador.v

Autor: Pablo Avila <jose.avilalopez@ucr.ac.cr>
Fecha: 22/11/2021

Descripcion:
  Contiene el modulo probador de un contador 'counter4' 
  sincronico de 4 bits, con linea de entrada de datos paralela 
  y habilitador; a partir de un banco de pruebas 'Test_bench'.

*********************************************************** */

// Includes
`include "counter4.v"
`include "Test_bench.v"

/*
* probador
* Agrega conexiones entre el UUT (contador de 4 bits) y su testbench.
*/
module probador();

	wire clk, enb, rco;
	wire [1:0] modo;
	wire [3:0] data, Q;

Test_bench singals_generator(.clk(clk), .enb(enb), .modo(modo), .data(data), .Q(Q), .rco(rco));
counter4 UUT(.clk(clk), .enb(enb), .modo(modo), .data(data), .Q(Q), .rco(rco));

endmodule
