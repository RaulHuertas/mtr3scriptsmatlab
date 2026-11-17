
definirParametrosMotorElectroCraftDPP728V120_v3
HallarValoresPIDV2
anguloPuntoOperacion = 0;
% 1. Linearize the model to get state-space matrices
[A, B, C, D] = linmod('SimuladorAislado10_12_11_2026');

% 2. Convert matrices into a State-Space model object
sys = ss(A, B, C, D);


% 3. Isolate Outport 1 and Inport 1 (Row 1, Column 1 of the system)
sys_isolated = sys(1, 1);
% 4. Generate the Bode plot
figure(1)
bode(sys_isolated);
grid on;
title('Bode Diagram: Inport 1 to Outport 1');
disp('Modelo de espacio de estados')
disp(sys)
matriz_controlabilidad = ctrb(A, B);
disp('Rango de matriz de controlabilidad')
rank(matriz_controlabilidad)

%changing ''
dc = 0.15
angulos = -90:1:90;
rangosControlabilidad = zeros(size(angulos));
disp('EVALUANDO CONTROLABILIDAD')
for k = 1:numel(angulos)
    anguloPuntoOperacion = angulos(k);
    [A_k, B_k, C_k, D_k] = linmod('SimuladorAislado10_12_11_2026');
    % disp(A_k)
    % disp(B_k)
    % disp(C_k)
    % disp(D_k)
    rangosControlabilidad(k) = rank(ctrb(A_k, B_k));
end

figure;
plot(angulos, rangosControlabilidad, 'LineWidth', 1.5);
grid on;
xlabel('Ángulo del punto de operación (rad)');
ylabel('Rango de la matriz de controlabilidad');
title('Rango de controlabilidad vs. ángulo del punto de operación');