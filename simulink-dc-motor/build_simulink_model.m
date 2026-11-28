function model = build_simulink_model()
p=motor_parameters(); model='dc_motor_pi';
if bdIsLoaded(model) || exist([model '.slx'],'file')
    error('Model already exists. Open dc_motor_pi instead.');
end
new_system(model); open_system(model);
set_param(model,'StopTime','10','Solver','ode45','RelTol','1e-8','AbsTol','1e-10','MaxStep','0.005','ReturnWorkspaceOutputs','on');
A=[-p.R/p.L -p.Ke/p.L;p.Kt/p.J -p.b/p.J];
B=[1/p.L 0;0 -1/p.J];
add_block('simulink/Sources/Constant',[model '/Reference'],'Value','10','Position',[30 65 65 95]);
add_block('simulink/Math Operations/Sum',[model '/Error'],'Inputs','+-','Position',[105 65 125 95]);
add_block('simulink/Math Operations/Gain',[model '/Kp'],'Gain','20','Position',[160 30 210 60]);
add_block('simulink/Continuous/Integrator',[model '/Integral'],'Position',[160 115 190 145]);
add_block('simulink/Math Operations/Gain',[model '/Ki'],'Gain','40','Position',[225 115 275 145]);
add_block('simulink/Math Operations/Sum',[model '/PI voltage'],'Inputs','++','Position',[310 65 330 95]);
add_block('simulink/Sources/Step',[model '/Load torque'],'Time','3','Before','0','After','0.1','Position',[300 180 330 210]);
add_block('simulink/Signal Routing/Mux',[model '/Inputs'],'Inputs','2','Position',[380 65 385 200]);
add_block('simulink/Continuous/State-Space',[model '/Motor'],'A',mat2str(A),'B',mat2str(B),'C','eye(2)','D','zeros(2)','X0','[0;0]','Position',[430 90 530 160]);
add_block('simulink/Signal Routing/Demux',[model '/Outputs'],'Outputs','2','Position',[575 90 580 160]);
add_block('simulink/Sinks/Scope',[model '/Speed scope'],'Position',[650 145 690 175]);
add_block('simulink/Sinks/To Workspace',[model '/Speed log'],'VariableName','speed_log','SaveFormat','Timeseries','Position',[650 200 750 230]);
add_block('simulink/Sinks/To Workspace',[model '/Current log'],'VariableName','current_log','SaveFormat','Timeseries','Position',[650 45 750 75]);
links={'Reference/1','Error/1';'Error/1','Kp/1';'Error/1','Integral/1';'Integral/1','Ki/1';'Kp/1','PI voltage/1';'Ki/1','PI voltage/2';'PI voltage/1','Inputs/1';'Load torque/1','Inputs/2';'Inputs/1','Motor/1';'Motor/1','Outputs/1';'Outputs/1','Current log/1';'Outputs/2','Speed scope/1';'Outputs/2','Speed log/1';'Outputs/2','Error/2'};
for k=1:size(links,1), add_line(model,links{k,1},links{k,2},'autorouting','on'); end
save_system(model);
end
