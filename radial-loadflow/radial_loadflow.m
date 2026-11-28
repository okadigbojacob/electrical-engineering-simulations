function out = radial_loadflow(scale)
% Balanced three-phase radial feeder, constant PQ loads, per-unit model.
if nargin == 0, scale = 1; end
validateattributes(scale, {'numeric'}, {'real','finite','scalar','nonnegative'});
Sbase = 1e6; Vbase = 11000; Zbase = Vbase^2/Sbase;
% Branches: sending bus, receiving bus, R (ohm), X (ohm).
branch = [1 2 1.2 0.8; 2 3 1.5 1.0; 3 4 1.0 0.7; 2 5 1.8 1.2];
% Three-phase loads in kW and kvar, buses 1 through 5.
loadPQ = [0 0; 150 70; 250 120; 180 85; 220 100];
s = scale*(loadPQ(:,1)+1i*loadPQ(:,2))*1000/Sbase;
z = (branch(:,3)+1i*branch(:,4))/Zbase;
V = ones(5,1); ib = zeros(4,1);
for k = 1:200
    if any(abs(V)<0.1), error('Voltage collapse or invalid operating point.'); end
    inj = conj(s./V);
    for b = 4:-1:1
        f = branch(b,1); t = branch(b,2);
        ib(b) = inj(t);
        inj(f) = inj(f)+ib(b);
    end
    next = ones(5,1);
    for b = 1:4
        next(branch(b,2)) = next(branch(b,1))-z(b)*ib(b);
    end
    if max(abs(next-V))<1e-10
        V = next; break
    end
    V = next;
end
if k == 200, error('Load flow did not converge.'); end
% Recompute branch currents at converged voltages.
inj = conj(s./V);
for b = 4:-1:1
    f = branch(b,1); t = branch(b,2);
    ib(b) = inj(t); inj(f) = inj(f)+ib(b);
end
loss = abs(ib).^2.*z*Sbase/1000;
source = V(1)*conj(inj(1))*Sbase/1000;
out = struct('voltage_pu',abs(V),'angle_deg',angle(V)*180/pi, ...
    'current_A',abs(ib)*Sbase/(sqrt(3)*Vbase), ...
    'branch_loss_kW',real(loss),'total_loss_kW',sum(real(loss)), ...
    'source_kVA_complex',source,'load_kVA_complex',sum(s)*Sbase/1000, ...
    'balance_error_kVA',abs(source-sum(s)*Sbase/1000-sum(loss)), ...
    'iterations',k);
end
