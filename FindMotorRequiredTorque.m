clc;

%% Todo en el sistema métrico

viscous_friction_k = 1.146e-5;
rotor_inertia = gramsCM2ToKgMeters2(12358.5);%% Nm


gear_ratio_reference = 100;

torque_load = 418.9193;%% Nm
max_ang_acc = 2.5;
max_ang_speed = 1.6;



requiredMotorTorque_z  = requiredMotorTorqueZaccarian( ...
    torque_load, ...
    rotor_inertia,...
    viscous_friction_k,...
    max_ang_acc,...
    max_ang_speed,...
    gear_ratio_reference...
);


fprintf('requiredMotorTorque_z: %g\n', requiredMotorTorque_z)
