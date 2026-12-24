clc;
close all;
%% Todo en el sistema métrico

viscous_friction_k = 10*1.146e-5;
rotor_inertia = gramsCM2ToKgMeters2(12358.5);
rotor_inertia = 4*10e-3;

gear_ratio_reference = 100;

torque_load = 252.4;%% Nm
max_ang_acc = 2.5;
max_ang_speed = 1.6;

JMax = 1.23e-3;
syms F
syms n
syms J

requiredMotorTorque_z  = requiredMotorTorqueZaccarian( ...
    torque_load, ...
    JMax,...
    0,...
    max_ang_acc,...
    max_ang_speed,...
    n...
);
motor_speed_engine = radps2rpm(max_ang_speed*n);
motor_speed_engine_rpm = radps2rpm(motor_speed_engine);
max_static_power = torque_load * max_ang_speed;
k_safety_factor = 1.5;
max_static_power_required = max_static_power*k_safety_factor;
requiredMotorTorque_z_top = subs(requiredMotorTorque_z,J,1.23e-3)*k_safety_factor;

fprintf('max_static_power_required: %s\n', max_static_power_required);
fprintf('max_static_power_required: %.2fKW\n', max_static_power_required/1000);

fprintf('requiredMotorTorque_z: %s\n', char(requiredMotorTorque_z)); 
fprintf('requiredMotorTorque_z_top: %s\n', char(requiredMotorTorque_z_top)); 

n_values = 1:5:200;

requiredMotorTorque_z_top_solutions = double(subs(requiredMotorTorque_z_top, n, n_values));
requiredMotorRPM_z_top_solutions = double(subs(motor_speed_engine_rpm, n, n_values));

plot(n_values, requiredMotorTorque_z_top_solutions, '-o');
grid on;
xlabel('Relacion de Cambios(n)');
ylabel('Torque requerido(Tm)');
set(gca, 'FontSize', 22);
%%yline([10, 6, 2]);
yyaxis right;
plot(n_values, int32(requiredMotorRPM_z_top_solutions), '-s');

ax = gca;
ax.YAxis(2).Exponent = 0;
ytickformat('%.0f');

%set(findall(gca, 'Type', 'Line'), 'LineWidth', 3);
ylabel('RPM de motor');
%set(findall(gca, 'Type', 'Line'), 'LineWidth', 3);