close all;
clc;
format SHORTG;
%Se define la función de transferencia del motor SIN su lazo de control
function y = pidController(p,i,d,s)
y = (p+(i/s)+(d*s));
end

s = tf('s');

partA = 1/(Lm*s+Rm);
partB = 1/(Jeq*s+Bm);
motor = feedback(partA*partB,Kb)/relacionEngranajes;
%disp('Funcion de transferencia del motor:')
%disp(motor)
%% Primer bucle, estimaciones iniciales de Ki
%Se define el intervalo de los valores de Ki
rango = 0.00:1000:10000;
sRango = size(rango);
%Se crea una tabla donde alamcenar resultados
soluciones = zeros(sRango(2), 5);
indice = 1;
%Se realiza la simulación por cada valor de Ki
for Ki = rango
    %Se define la función de transferencia del motor CONs su lazo de control
    
    motorConPIDVelocidad = feedback(Ki*(1)*motor,1);
    resultado = stepinfo(motorConPIDVelocidad);
    %Se almacenan los resultados en las tablas
    soluciones(indice,:) = [    Ki, ...
                                resultado.RiseTime, ...
                                resultado.SettlingTime, ...
                                resultado.Overshoot, ...
                                resultado.Peak ];
    indice = indice+1;

end
%disp("Soluciones iniciales(Control Velocidad, bucle 1): ")
%disp(soluciones)


%% Soluciones más refinadas 
rango = 0:100:1000;
sRango2 = size(rango);
%Se crea una tabla donde alamcenar resultados
soluciones2 = zeros(sRango2(2), 5);
indice = 1;
%Se realiza la simulación por cada valor de Ki
for Ki = rango
    %Se define la función de transferencia del motor CONs su lazo de control
    motorConPIDVelocidad = feedback(Ki*(1)*motor,1);
    resultado = stepinfo(motorConPIDVelocidad);
    %Se almacenan los resultados en las tablas
    soluciones2(indice,:) = [    Ki, ...
        resultado.RiseTime, ...
        resultado.SettlingTime, ...
        resultado.Overshoot, ...
        resultado.Peak ];
    indice = indice+1;
end

%Se muestra la tabla de resultados
%disp("Soluciones iniciales(Control Velocidad, bucle 2): ")
%disp(soluciones2)
%writematrix(soluciones2, 'PIDVelocidadSim2.csv');
%Se muestra la tabla de resultados
%KiWElegido = 11600;
K_ZG_W_Elegido = 100;
T_ZG_W_Elegido = (0.0182-0.00621);
P_W =  0.6*K_ZG_W_Elegido*factorReductorDeEsfuerzo;
I_W =  0.5*T_ZG_W_Elegido*factorReductorID;
D_W = 0.12*T_ZG_W_Elegido*factorReductorID;
%figure(1)
%step(feedback(K_ZG_W_Elegido*(1)*motor,1),10)


motorConPIDVelocidad = feedback(pidController(P_W,I_W,D_W,s)*motor,1);
%figure(1)
%step(motorConPIDVelocidad, 10)




%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%CONTROL DE POSICION
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Control de posición, bucle 1
%KiWElegido = 12220;

rango = 0.1:10:100;
sRangoPos1 = size(rango);
indice = 1;
solucionesPos1 = zeros(sRangoPos1(2), 5);
for KposCr = rango
    %Se define la función de transferencia de la planta CONs su lazo de 
    %control
    motorConPIDPosicion = feedback(KposCr*motorConPIDVelocidad*(1/s), 1);
    resultado = stepinfo(motorConPIDPosicion);
    %Se almacenan los resultados en las tablas
    solucionesPos1(indice,:) = [    KposCr, ...
                                resultado.RiseTime, ...
                                resultado.SettlingTime, ...
                                resultado.Overshoot, ...
                                resultado.Peak ];
    indice = indice+1;
end
%disp("Soluciones iniciales(Control Posicion, bucle 1): ")
%disp(solucionesPos1);
%csvwrite('PIDPosiciónSim1.csv',solucionesPos1);


%% Control de posición, bucle 2
%rango = 40:0.5:50;
rango = 16:0.25:19;
sRangoPos2 = size(rango);
indice = 1;
solucionesPos2 = zeros(sRangoPos2(2), 5);
for KposCr = rango
    %Se define la función de transferencia de la planta CONs su lazo de 
    %control
    motorConPIDPosicion = feedback(KposCr*motorConPIDVelocidad*(1/s), 1);
    resultado = stepinfo(motorConPIDPosicion);
    %Se almacenan los resultados ean las tablas
    solucionesPos2(indice,:) = [    KposCr, ...
                                resultado.RiseTime, ...
                                resultado.SettlingTime, ...
                                resultado.Overshoot, ...
                                resultado.Peak ];
    indice = indice+1;
end
%disp("Soluciones iniciales(Control Posicion, bucle 2): ")
%disp(solucionesPos2)
%csvwrite('PIDPosiciónSim2.csv',solucionesPos2);

%% Simulacion PID posición
%KCriticaPosicion = 17.5;
KCriticaPosicion = 327.5;

%KiWElegido = 11600;
K_ZG_Pos_Elegido = 250.5;
T_ZG_Pos_Elegido = (0.0255-0.0115);
P_Pos =  0.6*K_ZG_Pos_Elegido*factorReductorDeEsfuerzo;
I_Pos =  0.5*T_ZG_Pos_Elegido*factorReductorID;
D_Pos = 0.12*T_ZG_Pos_Elegido*factorReductorID;
motorConPIDPosicionFinal = feedback(pidController(P_Pos,I_Pos,D_Pos,s)*motorConPIDVelocidad*(1/s), 1);


return
%figure(3);
%step(feedback(K_ZG_Pos_Elegido*motorConPIDVelocidad*(1/s), 1), 10)
%return

%figure(4);
%step(motorConPIDPosicionFinal, 3)
resultadoFinal = stepinfo(motorConPIDPosicionFinal);
%disp("Función de transferencia del motor con PID de velocidad: ");
%disp(motorConPIDVelocidad);
%disp("Función de transferencia del motor con PID de posición: ");
%disp(motorConPIDPosicionFinal);

%disp("Ecuacion caracteristica PID de velocidad: ");
%figure(1)
%plotZerosYPolos(motorConPIDVelocidad)
%figure(2)
%plotZerosYPolos(motorConPIDPosicionFinal)


errorEstacionarioVelocidad_tf = 1/(1+P_W*motor);
%disp("TF Error estacionario de velocidad: ");
%disp(errorEstacionarioVelocidad_tf);
errorEstacionarioVelocidad = evalfr(errorEstacionarioVelocidad_tf,0);
%disp("Valor del error estacionario de velocidad(%): ");
%disp(num2str(errorEstacionarioVelocidad*100, 12));



errorEstacionarioPosicion_tf = 1/(1+P_Pos*motorConPIDVelocidad/s);
disp("TF Error estacionario de posición: ");
disp(errorEstacionarioPosicion_tf);
errorEstacionarioPosicion = evalfr(errorEstacionarioPosicion_tf,0);
disp("Valor del error estacionario de posición(%): ");
disp(num2str(errorEstacionarioPosicion*100, 12));



%Calculos coeficientes del PID
disp("Valores criticos control de velocidad: ")
disp(K_ZG_W_Elegido)
disp(T_ZG_W_Elegido)
disp("Coeficientes PID de velocidad: ")
disp(P_W)
disp(I_W)
disp(D_W)
disp("Valores criticos control de posición: ")
disp(K_ZG_Pos_Elegido)
disp(T_ZG_Pos_Elegido)
disp("Coeficientes del PID de posición: ")
disp(P_Pos)
disp(I_Pos)
disp(D_Pos)
disp("Tiempo de subida final: ")
disp(resultadoFinal.RiseTime)

disp("Planta retroalimentaa con el controlador de velocidad: ")
disp(motorConPIDVelocidad)
errorEstacionarioVelocidad = abs(1 - dcgain(motorConPIDVelocidad));
disp("Error estacionario velocidad: ")
disp(errorEstacionarioVelocidad)

disp("Planta final(Incluyendo ambos controladores): ")
disp(motorConPIDPosicionFinal)
errorEstacionarioPosicion = abs(1 - dcgain(motorConPIDPosicionFinal));
disp("Error estacionario posicion: ")
disp(errorEstacionarioPosicion)

disp('Polos planta con controlador de velocidad');
polosFinalesVelocidad = pole(motorConPIDVelocidad);
disp(polosFinalesVelocidad)
disp('Polos planta con controlador de velocidad');
polosFinales = pole(motorConPIDPosicionFinal);
disp(polosFinales)

if isstable(motorConPIDPosicionFinal)
    disp('The system is stable');
else
    disp('The system is unstable');
end
