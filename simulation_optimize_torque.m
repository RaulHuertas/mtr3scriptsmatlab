clc;

definirParametrosMotorElectroCraftDPP728V120_v3
factoresReduccionEsfuerzo

factorValues = 0.1:0.1:5;
maxTorque = nan(size(factorValues));
maxCurrent = nan(size(factorValues));

for k = 1:numel(factorValues)
    assignin('base', 'factorReductorDeEsfuerzo', factorValues(k));
    
    HallarValoresPIDV2
    model = bdroot;
    simOut = sim(model, 'ReturnWorkspaceOutputs', 'on');

    try        
        torque = simOut.maxTorqueMotor.Data(end);
    catch
        torque = [];
    end

    maxTorque(k) = torque;
    
end

[minimumTorque, index] = min(maxTorque);
factorOptimo = factorValues(index);

fprintf('factorReductorDeEsfuerzo óptimo para el torque: %.2f\n', factorOptimo);
fprintf('MaximoTorque mínimo: %.6g\n', minimumTorque);

return
% 
% for k = 1:numel(factorValues)
%     assignin('base', 'factorReductorDeEsfuerzo', factorValues(k));
% 
%     HallarValoresPIDV2
%     model = bdroot;
%     simOut = sim(model, 'ReturnWorkspaceOutputs', 'on');
% 
%     try        
%         torque = simOut.maxCurrent.Data(end);
%     catch
%         torque = [];
%     end
% 
%     maxCurrent(k) = torque;
% 
% end
% 
% [minimumCurrent, index] = min(maxCurrent);
% factorOptimo = factorValues(index);
% 
% fprintf('factorReductorDeEsfuerzo óptimo para la corriente: %.2f\n', factorOptimo);
% fprintf('Corriente-máxima mínima: %.6g\n', minimumCurrent);
% 
