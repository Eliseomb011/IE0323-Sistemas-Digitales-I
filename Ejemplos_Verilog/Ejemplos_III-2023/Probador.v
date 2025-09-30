/* ***********************************************************
                    Universidad de Costa Rica
                 Escuela de Ingenieria Electrica
                             IE0323
                     Circuitos Digitales 1

                           Probador.v

Autor: Pablo Avila <jose.avilalopez@ucr.ac.cr>
Carnet: C12345
Fecha: 22/11/2021

Descripcion: Probador de Mux2x1.

*********************************************************** */

// Includes
`include "Mux_2x1.v"

// Timescale unidad de tiempo / resolucion
`timescale 10ns/1ns

// Constantes
`define BYTE 8


/*
Module Probador
Descripcion: Tiene impresiones en consola. Una instancia de Mux2x1
con sus respectivas senales conectadas.
*/
module Probador();

// Variables
reg datos [0:1]; // Array de regs, que es diferente a un vector de regs.
reg control;
wire salidaQ;

// Instancias
Mux2x1 miMux_1(.I0(datos[0]), .I1(datos[1]), .S(control), .Q(salidaQ));


// Inicializacion de senales
initial
begin
$dumpfile("SimulacionDeMux2x1.vcd");
$dumpvars;

datos[0] = 1;
datos[1] = 0;
control = 0;

$display("Hola Mundo!");
$display("Un byte tiene %d bits.", `BYTE);
end


// Simulacion
always @(control, datos[0])
begin

$monitor("La salida Q del Mux2x1 es igual a: %b", salidaQ);

// Prueba de cambio en la senal de control
#2 control = 1;
#2 control = 0;

// Prueba de cambio en los datos.
#2 datos[0] = 0;

#10 $finish;
end
endmodule
