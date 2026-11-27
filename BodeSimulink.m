clc;
clear;
clear all;
definirParametrosMotorElectroCraftDPP728V120_v3
HallarValoresPIDV2
global dc;
global anguloPuntoOperacion;
dc = -0.15;
anguloPuntoOperacion = deg2rad(-9);
anguloPuntoOperacion = 0;


modelo = 'ModeloPlanta';
load_system(modelo);

sysLinearizado = linearize(modelo);
[A, B, C, D] = ssdata(sysLinearizado);
sys = ss(A, B, C, D);

matriz_controlabilidad = ctrb(A, B);
disp('Rango de matriz de controlabilidad')
rank(matriz_controlabilidad)

figure(1)
bode(sys);

%changing 

return

dcValores = linspace(-0.15, 0.15, 10);
anguloValores = linspace(deg2rad(-15), deg2rad(15), 10);
rangosDC = zeros(numel(dcValores), numel(anguloValores));

for j = 1:numel(dcValores)
    dc = dcValores(j);
    for k = 1:numel(anguloValores)
        anguloPuntoOperacion = anguloValores(k);
        [A_dc, B_dc, ~, ~] = linmod('SimuladorAislado10_12_11_2026');
        rangosDC(j, k) = rank(ctrb(A_dc, B_dc));
    end
end


[DC, Angulo] = meshgrid(dcValores, anguloValores);

figure;
surf(DC, rad2deg(Angulo), rangosDC');
shading interp;
colorbar;
xlabel('DC');
ylabel('Ángulo del punto de operación (grados)');
zlabel('Rango de controlabilidad');
title('Rango de controlabilidad en función de DC y ángulo');
grid on;