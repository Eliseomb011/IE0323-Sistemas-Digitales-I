/* ***********************************************************
                    Universidad de Costa Rica
                 Escuela de Ingenieria Electrica
                             IE0323
                     Circuitos Digitales 1

                           Mux_4x1.v

Autor: Pablo Avila <jose.avilalopez@ucr.ac.cr>
Carnet: C12345
Fecha: 22/11/2021

Descripcion: Definicion de un Mux 4x1 estructural.
*********************************************************** */

// Includes
`include "Mux_2x1.v"

/*
Module Mux4x1
Descripcion: Definicion de un Mux 4x1 estructural.
*/
module Mux4x1(
							input wire [0:3] I,
							input wire [0:1] S,
							output wire Q
							);

// Variables Internas 
wire cables [0:1];

// Muxes
Mux2x1 muxArriba(.I0(I[0]), .I1(I[1]), .S(S[1]), .Q(cables[0]));
Mux2x1 muxAbajo(.I0(I[2]), .I1(I[3]), .S(S[1]), .Q(cables[1]));
Mux2x1 muxFinal(.I0(cables[0]), .I1(cables[1]), .S(S[0]), .Q(Q));
endmodule

