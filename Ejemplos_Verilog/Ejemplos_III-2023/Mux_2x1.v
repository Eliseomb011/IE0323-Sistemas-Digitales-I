/* ***********************************************************
                    Universidad de Costa Rica
                 Escuela de Ingenieria Electrica
                             IE0323
                     Circuitos Digitales 1

                           Mux_2x1.v

Autor: Pablo Avila <jose.avilalopez@ucr.ac.cr>
Carnet: C12345
Fecha: 22/11/2021

Descripcion: Definicion de un Mux 2x1 en RTL.
*********************************************************** */

/*
Module Mux2x1
Descripcion: Definicion de un Mux 2x1 en RTL.
*/
module Mux2x1(
							input wire I0,
							input wire I1,
							input wire S,
							output wire Q
							);

assign Q = S ? I1 : I0; 
endmodule


