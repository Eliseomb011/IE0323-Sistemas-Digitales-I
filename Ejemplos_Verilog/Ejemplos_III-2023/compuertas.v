/* ***********************************************************
                    Universidad de Costa Rica
                 Escuela de Ingenieria Electrica
                             IE0323
                     Circuitos Digitales 1

                           compuertas.v

Autor: Pablo Avila <jose.avilalopez@ucr.ac.cr>
Fecha: 29/11/2021

Descripcion:
  Conectivas logicas de 2 entradas.

*********************************************************** */


/* AND: Conectiva logica AND de dos entradas.
Entradas: 
- wire A: Primer patilla.
- wire B: Segunda patilla.

Salidas:
- wire C: Salida con el resultado de la operacion logica A*B
*/
module AND (
            input wire A, B, 
            output wire C);

assign C = A & B;

endmodule
