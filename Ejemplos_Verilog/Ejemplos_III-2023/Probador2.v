/* ***********************************************************
                    Universidad de Costa Rica
                 Escuela de Ingenieria Electrica
                             IE0323
                     Circuitos Digitales 1

                           Probador2.v

Autor: Pablo Avila <jose.avilalopez@ucr.ac.cr>
Carnet: C12345
Fecha: 22/11/2021

Descripcion: Probador de Mux4x1.

*********************************************************** */

// Includes
`include "Mux_4x1.v"

// Timescale unidad de tiempo / resolucion
`timescale 10ns/1ns


/*
Module Probador2
Descripcion: Tiene una instancia de Mux4x1
con sus respectivas senales conectadas.
*/
module Probador2();

// Variables
reg [0:3] datos; // Vector de regs.
reg [0:1] control;
wire salidaQ;

// Instancias
Mux4x1 mux_4x1(.I(datos[0:3]), .S(control[0:1]), .Q(salidaQ));


// Inicializacion de senales
initial
begin
$dumpfile("SimulacionDeMux4x1.vcd");
$dumpvars;

datos[0:3] = {1'b1, 1'b0, 1'b0, 1'b1};
control[0:1] = 2'b11; // 11 -> I3

end


// Simulacion
always @(control[0:1], datos[0:3])
begin

$monitor("La salida Q del Mux4x1 es igual a: %b", salidaQ);

// Prueba de cambio en la senal de control
#2 control[0] = 0; // Escojo mux de arriba con I1.
#2 control[1] = 0; // Escojo I0.

// Prueba de cambio en los datos.
#2 datos[0] = 0;

#10 $finish;
end
endmodule
