/* ***********************************************************
                    Universidad de Costa Rica
                 Escuela de Ingenieria Electrica
                             IE0323
                     Circuitos Digitales 1
                         Proyecto Final

                         Sist_Seguridad.v

Autores:
Jean Carlo Chinchilla Mora, Carné:C02276
Eliseo Morales Brenes, Carné:C15207
Sebastián López López B74267
Fecha: 05/07/2024

Descripcion:
Se diseña el sistema de seguridad de la empresa Patitos S.A. La empresa ha tenido problemas de robos anteriormente, por lo que
desean instalar un sistema de sensores y alarmas que pueda encargarse de llamar a la
policía en caso de un siniestro. 

Se implementa la máquina de estados descrita en el diagrama ASM expuesto en el enunciado 
para diseñar el módulo de seguridad que permite realizar los diferentes cambios de estados y
detectar alguna actividad no deseada activado luces y alarmas dependiendo del estado en que se encuentre. 


*********************************************************** */

module Sist_Seguridad(
    input wire clk,  // Entrada Reloj
    input wire rst,  // Entrada Reset
    input wire H0, V1, P0, P1, V0, M0, M1, R0, PW, // Entradas Ventana0, Ventana1, Puerta0, Puerta1, Humo, Movimiento1, Movimiento2, Crónometro, Contraseña
    output reg A0, I0, L0 // Salidas Alarma Robo, Alarma Incendio, Luces Advertencia
    );
    
    reg [2:0] estado_presente, proximo_estado; //2^3
    
    // Asignación de estados .
    parameter Estado_Desarmado= 3'b000;
    parameter Estado_Armado = 3'b111;
    parameter Estado_Robo = 3'b010;
    parameter Estado_Incendio = 3'b001;
    parameter Se_Autoriza_Entrada = 3'b011;
    parameter Entrada_Autorizada_Fallida = 3'b100;



    // Memoria de estados.
    always @(posedge clk or posedge rst) begin
        if (rst)
            estado_presente <= Estado_Desarmado;
        else
            estado_presente <= proximo_estado;  
    end

    // Logica de cálculo de próximo estado. Aquí se sigue los caminos que muestra el diagrama ASM para cada estado
    always @(*) begin
        case (estado_presente)

            Estado_Desarmado: begin // El Estado Desarmado puede pasar al Estado Incendio, Estado Armado o Regresar
                if (H0) proximo_estado = Estado_Incendio;
                    else if (PW & R0) proximo_estado = Estado_Armado;
                        else proximo_estado = Estado_Desarmado;
            end
            
            Estado_Armado: begin // El Estado Desarmado puede pasar al Estado Incendio, Estado Robo, Estado Entrada Autorizada ó Regresar
                if (H0) proximo_estado = Estado_Incendio;
                else if (V0 | V1 | M0 | M1) proximo_estado = Estado_Robo;
                else if (P0 | P1) proximo_estado = Se_Autoriza_Entrada;
                else proximo_estado = Estado_Armado;
            end
            
            Estado_Robo: begin // El Estado Robo puede pasar al Estado Desarmado o Regresar
                if (PW) proximo_estado = Estado_Desarmado;
                else proximo_estado = Estado_Robo;
            end
            
            Estado_Incendio: begin // El Estado Incendio puede pasar al Estado Desarmado o Regresar
                if (PW) proximo_estado = Estado_Desarmado;
                else proximo_estado = Estado_Incendio;
            end
            
            Se_Autoriza_Entrada: begin // Según las combinaciones de R0 y PW puede tomar algún estado (2^2 para representar cada combinación y a que estado cambia)
                case ({R0,PW})
                    2'b00: proximo_estado = Entrada_Autorizada_Fallida;
                    2'b01: proximo_estado = Estado_Desarmado;
                    2'b1?: proximo_estado = Estado_Robo; //Idependientemente del segundo bit siempre va al Estado de Robo    
                endcase
            end
            
            Entrada_Autorizada_Fallida: begin // El Estado Entrada Fallida puede pasar al Estado Robo ó Estado Desarmado
                if (PW) proximo_estado = Estado_Desarmado;
                else proximo_estado = Estado_Robo;
            end
            
        endcase
    

    // Logica de cálculo de salidas. (Cuales luces o Alarmas se encienden)
        A0 = (estado_presente == Estado_Robo) ? 1 : 0; // Si es verdadero retorna 1, si es falso retorna 0
        I0 = (estado_presente == Estado_Incendio) ? 1 : 0;
        // Luces de Advertencia presentes en Incendio, Robo, Entrada Autorizada, Autorizada Fallida (se ocupa el operador OR "|")
        L0 = ((estado_presente == Estado_Incendio) | (estado_presente == Estado_Robo) | (estado_presente == Se_Autoriza_Entrada) | (estado_presente == Entrada_Autorizada_Fallida)) ? 1 : 0;
    end


endmodule