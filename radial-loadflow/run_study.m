% Load sweep and voltage profile.
clear; clc;
scales = [0.25 0.5 0.75 1 1.25 1.5];
v = zeros(5,numel(scales)); loss = zeros(size(scales));
for k = 1:numel(scales)
    r = radial_loadflow(scales(k));
    v(:,k) = r.voltage_pu; loss(k) = r.total_loss_kW;
end
r = radial_loadflow(1);
disp(table((1:5)',r.voltage_pu,r.angle_deg,'VariableNames',{'Bus','Voltage_pu','Angle_deg'}));
fprintf('Total active loss: %.4f kW\n',r.total_loss_kW);
fprintf('Power balance residual: %.3g kVA\n',r.balance_error_kVA);
figure; plot(1:5,v,'-o'); grid on; xlabel('Bus'); ylabel('Voltage (p.u.)');
legend(compose('%.2f p.u. load',scales),'Location','best'); title('Bus voltage profiles');
figure; plot(scales,loss,'-o'); grid on; xlabel('Load multiplier'); ylabel('Active loss (kW)'); title('Feeder losses');
