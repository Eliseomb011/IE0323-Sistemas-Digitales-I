/* ***********************************************************
                    Universidad de Costa Rica
                 Escuela de Ingenieria Electrica
                             IE0323
                     Circuitos Digitales 1

                    Sist_Seguridad_Test.v

Autores:
Jean Carlo Chinchilla Mora, Carné:C02276
Eliseo Morales Brenes, Carné:C15207
Sebastián López López B74267
Fecha: 05/07/2024

Descripcion:

Módulo con el conjunto de pruebas para el módulo Sist_Seguridad.v. Aquí se realiza cada prueba mencionada en las instrucciones del trabajo,
Activando o desactivado cada entrada para cada estado según el diagrama ASM.
Se añadió una octava prueba para poder ver el funcionamiento del sensor de movimineto,

*********************************************************** */


module Sist_Seguridad_Tests ( // Entradas y salidas del módulo
    output reg clk, rst, V0, V1, P0, P1, H0, M0, M1, R0, PW,
    input wire A0, I0, L0
);
    // Se crea el clk que cambie cada 1u nidad de tiempo:
    initial clk = 0;
    always #1 clk = ~clk;
    initial begin
        $dumpfile("Sist_Seguridad.vcd");
        $dumpvars;
    
    // Pruebas:

        // Prueba 1: El sistema comienza desarmado y se arma correctamente
        // Se sigue el camino de A a B del diagrama ASM
        rst=1;
        #1 rst = 0;
        #3 H0 = 0;
        #1 PW = 1;
        #2 R0 = 1;
        #3; // Espera 3 unidades de tiempo sin cambiar ninguna señal.
        PW = 0;
        R0 = 0;
        
        // Prueba 2: El sistema comienza desarmado y se abre una ventana
        // Simplemente se activa V0
        #3 rst = 1;
        #1 rst = 0;
        V0 = 1;
        #3; // Espera 3 unidades de tiempo sin cambiar ninguna señal.
        V0 = 0;

        // Prueba 3: El sistema comienza armado y se desarma correctamente
        // Se pone en estado armado y se aplica un rest para volver a 000 (Estado desarmado)
        #3 rst = 1;
        #1 rst = 0;
        H0 = 0; // Armar el sistema
        PW = 1;
        R0 = 1; 
        #3 rst = 1; // Desarmar el sistema
        #2 rst = 0;
        PW = 0;
        R0 = 0; 
        #3; // Espera 3 unidades de tiempo sin cambiar ninguna señal.

        // Prueba 4: El sistema comienza armado y se abre una ventana
        // Se arma el sistema y se espara para abrir una ventana
        #3 rst = 1;
        #1 rst = 0;
        H0 = 0; // Armar el sistema
        PW = 1;
        R0 = 1; 
        #4 V1 = 1; // Se abre la ventana 
        PW = 0;
        R0 = 0;
        #3; // Espera 3 unidades de tiempo sin cambiar ninguna señal.
        V1 = 0;

        // Prueba 5: El sistema comienza armado, se abre una puerta, el usuario ingresa la contraseña correcta
        #3 rst = 1;
        #1 rst = 0;
        H0 = 0; // Armar el sistema
        PW = 1;
        R0 = 1;
        #3 P1 = 1; // Se abre la puerta
        // Pasa al estado D y se hace 01 para poner la contraseña correcta e ir al estado A
        R0 = 0;
        #3; // Espera 3 unidades de tiempo sin cambiar ninguna señal.
        P1 = 0;
        PW = 0;

        // Prueba 6: El sistema comienza armado, se abre una puerta, el usuario ingresa la contraseña incorrecta dos veces
        #4 rst = 1;
        #1 rst = 0;
        H0 = 0; // Armar el sistema
        PW = 1;
        R0 = 1;
        #3 P1 = 1; // Se abre la puerta
        // Pasa al estado D y se hace 00 para poner la contraseña incorrecta e ir al estado E
        #1 R0 = 0;
        #1 PW = 0;
        #3; // Espera 3 unidades de tiempo sin cambiar ninguna señal.
        P1 = 0;

        // Prueba 7: El sistema comienza armado y se activa la alarma contra incendios
        #3 rst = 1;
        #1 rst = 0;
        H0 = 0; // Armar el sistema
        PW = 1;
        R0 = 1;
        #3 H0 = 1;
        R0 = 0;
        PW = 0;
        #3; // Espera 3 unidades de tiempo sin cambiar ninguna señal.
        H0 = 0;


        // Prueba 8: Se realiza una prueba más para probar el sensor de movimiento
        //El sistema comienza armado y se detecta movimiento, el usuario ingresa la contraseña correcta
        #3 rst = 1;
        #1 rst = 0;
        H0 = 0; // Armar el sistema
        PW = 1;
        R0 = 1;
        #3 M1 = 1; // Se detecta movimiento 
        PW = 0;
        R0 = 0;
        #2 PW = 1;
        #2 M1 = 0;
        PW = 0;


        // Prueba 3: El sistema comienza armado y se desarma correctamente
        // Siguiendo el diagrama ASM
        #3 rst = 1;
        #1 rst = 0;
        H0 = 0; // Armar el sistema
        PW = 1;
        R0 = 1; 
        #3 P1 = 1; // Desarmar el sistema
        PW = 0;
        R0 = 0; 
        #2;
        PW = 1;
        R0 = 0; 
        #3; // Espera 3 unidades de tiempo sin cambiar ninguna señal.
        P1 = 0;
        PW = 0;

        #5 $finish;


    end

endmodule