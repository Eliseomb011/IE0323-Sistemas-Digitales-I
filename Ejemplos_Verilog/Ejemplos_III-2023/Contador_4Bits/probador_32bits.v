/* ***********************************************************
                    Universidad de Costa Rica
                 Escuela de Ingenieria Electrica
                            IE0323
                   Circuitos Digitales 1

                        probador_32bits.v

Autor: Pablo Avila <jose.avilalopez@ucr.ac.cr>
Fecha: 22/11/2021

Descripcion:
  Contiene el modulo probador de un contador 'counter4' 
  sincronico de 4 bits, con linea de entrada de datos paralela 
  y habilitador; a partir de un banco de pruebas 'Test_bench'.

*********************************************************** */

// Includes
`include "counter4.v"
`include "Test_bench_32bits.v"

/*
* probador_32bits
* Agrega conexiones entre el UUT (contador de 32 bits) y su testbench.
*/
module probador_32bits();

  wire clk, E1, E2, E3, E4, E5, E6, E7, E8,
  R1, R2, R3, R4, R5, R6, R7, R8;
  wire [1:0] M;
  wire [31:0] Data;
  wire [31:0] Q;

/*
  counter4 contador_1(.clk(clk), .enb(E1), .modo(M), .data(Data[3:0]), .Q(Q[3:0]), .rco(R1));
  counter4 contador_2(.clk(clk), .enb( R1 | &M), .modo({M[0]&M[1], M[0]|M[1]}), .data(Data[7:4]), .Q(Q[7:4]), .rco(R2));
  counter4 contador_3(.clk(clk), .enb((E2 & R2) | &M), .modo({M[0]&M[1], M[0]|M[1]}), .data(Data[11:8]), .Q(Q[11:8]), .rco(R3));
  counter4 contador_4(.clk(clk), .enb((E3 & R3) | &M), .modo({M[0]&M[1], M[0]|M[1]}), .data(Data[15:12]), .Q(Q[15:12]), .rco(R4));
  counter4 contador_5(.clk(clk), .enb((E4 & R4) | &M), .modo({M[0]&M[1], M[0]|M[1]}), .data(Data[19:16]), .Q(Q[19:16]), .rco(R5));
  counter4 contador_6(.clk(clk), .enb((E5 & R5) | &M), .modo({M[0]&M[1], M[0]|M[1]}), .data(Data[23:20]), .Q(Q[23:20]), .rco(R6));
  counter4 contador_7(.clk(clk), .enb((E6 & R6) | &M), .modo({M[0]&M[1], M[0]|M[1]}), .data(Data[27:24]), .Q(Q[27:24]), .rco(R7));
  counter4 contador_8(.clk(clk), .enb((E7 & R7) | &M), .modo({M[0]&M[1], M[0]|M[1]}), .data(Data[31:28]), .Q(Q[31:28]), .rco(R8));
*/

  counter4 contador_1(.clk(clk), .enb(E1), .modo(M), .data(Data[3:0]), .Q(Q[3:0]), .rco(R1));
  counter4 contador_2(.clk(clk), .enb( R1 | &M), .modo({M[0]&M[1], M[0]|M[1]}), .data(Data[7:4]), .Q(Q[7:4]), .rco(R2));
  counter4 contador_3(.clk(clk), .enb((R1 & R2) | &M), .modo({M[0]&M[1], M[0]|M[1]}), .data(Data[11:8]), .Q(Q[11:8]), .rco(R3));
  counter4 contador_4(.clk(clk), .enb((R1 & R2 & R3) | &M), .modo({M[0]&M[1], M[0]|M[1]}), .data(Data[15:12]), .Q(Q[15:12]), .rco(R4));
  counter4 contador_5(.clk(clk), .enb((R1 & R2 & R3 & R4) | &M), .modo({M[0]&M[1], M[0]|M[1]}), .data(Data[19:16]), .Q(Q[19:16]), .rco(R5));
  counter4 contador_6(.clk(clk), .enb((R1 & R2 & R3 &R4 & R5) | &M), .modo({M[0]&M[1], M[0]|M[1]}), .data(Data[23:20]), .Q(Q[23:20]), .rco(R6));
  counter4 contador_7(.clk(clk), .enb((R1 & R2 & R3 &R4 & R5 & R6) | &M), .modo({M[0]&M[1], M[0]|M[1]}), .data(Data[27:24]), .Q(Q[27:24]), .rco(R7));
  counter4 contador_8(.clk(clk), .enb((R1 & R2 & R3 &R4 & R5 & R6 & R7) | &M), .modo({M[0]&M[1], M[0]|M[1]}), .data(Data[31:28]), .Q(Q[31:28]), .rco(R8));

  Test_bench_32bits signals_generator(.clk(clk), .enb(E1), .modo(M), .data(Data), .Q(Q), .rco(R1));
 
endmodule
