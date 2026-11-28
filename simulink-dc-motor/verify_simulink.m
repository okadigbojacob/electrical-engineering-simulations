function verify_simulink()
p=motor_parameters();
if ~exist('dc_motor_pi.slx','file'), build_simulink_model(); end
out=sim('dc_motor_pi'); s=out.get('speed_log'); c=out.get('current_log');
A=[-p.R/p.L -(p.Ke+p.Kp)/p.L p.Ki/p.L;p.Kt/p.J -p.b/p.J 0;0 -1 0];
rhs=@(t,x) A*x+[p.Kp*p.reference/p.L; -(t>=3)*p.load/p.J; p.reference];
[t,x]=ode45(rhs,(0:0.001:p.duration)',[0;0;0],odeset('RelTol',1e-10,'AbsTol',1e-12,'MaxStep',0.001));
assert(all(real(eig(A))<0),'Unstable controller');
assert(abs(s.Data(end)-10)<0.01,'Speed tracking failed');
assert(abs(c.Data(end)-11)<0.02,'Current equilibrium failed');
assert(max(abs(interp1(t,x(:,2),s.Time)-s.Data(:)))<0.02,'Speed mismatch');
assert(max(abs(interp1(t,x(:,1),c.Time)-c.Data(:)))<0.02,'Current mismatch');
disp('All five Simulink verification checks passed.');
figure; plot(s.Time,s.Data,'LineWidth',1.5); hold on; yline(10,'--'); xline(3,':'); grid on; xlabel('Time (s)'); ylabel('Speed (rad/s)'); title('Closed-loop motor speed');
figure; plot(c.Time,c.Data,'LineWidth',1.5); grid on; xlabel('Time (s)'); ylabel('Current (A)'); title('Armature current');
end
