/* ***********************************************************
                    Universidad de Costa Rica
                 Escuela de Ingenieria Electrica
                             IE0323
                     Circuitos Digitales 1

                   Sist_Seguridad_tb.v

Autores:
Jean Carlo Chinchilla Mora, Carné:C02276
Eliseo Morales Brenes, Carné:C15207
Sebastián López López B74267
Fecha: 05/07/2024

Descripcion:
Este módulo realiza pruebas utilizando la máquina de estados definida en el archivo Sist_Seguridad.v, 
y ejecuta los tests del archivo Sist_Seguridad_Tests.v para asegurar el correcto funcionamiento del sistema.
*********************************************************** */

`include "Sist_Seguridad.v"
`include "Sist_Seguridad_Tests.v"

module Sist_Seguridad_tb();
    
    wire clk, rst, ho, pw, ro, vo, v1, mo, m1, po, p1, io, lo, ao;

   //Máquina de estados
    Sist_Seguridad ASM (
        .clk(clk),
        .rst(rst), 
        .H0(ho),
        .PW(pw),
        .R0(ro),
        .V0(vo),
        .V1(v1),
        .M0(mo),
        .M1(m1),
        .P0(po),
        .P1(p1),
        .I0(io),
        .L0(lo),
        .A0(ao)
    );
    //Pruebas
    Sist_Seguridad_Tests Pruebas(
        .clk(clk),
        .rst(rst), 
        .H0(ho),
        .PW(pw),
        .R0(ro),
        .V0(vo),
        .V1(v1),
        .M0(mo),
        .M1(m1),
        .P0(po),
        .P1(p1),
        .I0(io),
        .L0(lo),
        .A0(ao)
    );

endmodule