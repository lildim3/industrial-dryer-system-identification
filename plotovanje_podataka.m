% s = 2
%% step pobuda
clear
close all
clc

%step pobuda 1
load('SISTEM_02_STEP_V_01.mat')
time = data.Time;
u_heater = data.U_heater;
u_fan = data.U_fan;
T_out = data.T_out;
Q_flow = data.Q_flow;

figure(1)

% Leva osa - temperatura
yyaxis left
plot(time, T_out, 'Color', [0 0.45 0.74], 'LineWidth', 1.2); 
ylabel('T_{out} [°C]', 'FontName', 'Times New Roman', 'FontSize', 12); 
% Desna osa - naponi
yyaxis right
plot(time, u_heater, 'Color', [0.85 0.33 0.10], 'LineWidth', 1.2);
hold on
plot(time, u_fan, 'Color', [0.5 0.1 0.1], 'LineWidth', 1.2);    
ylabel('U_{heater}, U_{fan} [V]', 'FontName', 'Times New Roman', 'FontSize', 12);
hold off

xlabel('t [s]', 'FontName', 'Times New Roman', 'FontSize', 12);
legend({'T_{out} [°C]', 'U_{heater} [V]', 'U_{fan} [V]'}, ...
    'FontName', 'Times New Roman', 'FontSize', 11, 'Location', 'southeast');
set(gca, 'FontName', 'Times New Roman', 'FontSize', 11);
grid on

% step pobuda 2
load('SISTEM_02_STEP_V_02.mat')
time = data.Time;
u_heater = data.U_heater;
u_fan = data.U_fan;
T_out = data.T_out;
Q_flow = data.Q_flow;

figure(2)

% Leva osa - temperatura
yyaxis left
plot(time, T_out, 'Color', [0 0.45 0.74], 'LineWidth', 1.2); 
ylabel('T_{out} [°C]', 'FontName', 'Times New Roman', 'FontSize', 12); 
% Desna osa - naponi
yyaxis right
plot(time, u_heater, 'Color', [0.85 0.33 0.10], 'LineWidth', 1.2);
hold on
plot(time, u_fan, 'Color', [0.5 0.1 0.1], 'LineWidth', 1.2);    
ylabel('U_{heater}, U_{fan} [V]', 'FontName', 'Times New Roman', 'FontSize', 12);
hold off

xlabel('t [s]', 'FontName', 'Times New Roman', 'FontSize', 12);
legend({'T_{out} [°C]', 'U_{heater} [V]', 'U_{fan} [V]'}, ...
    'FontName', 'Times New Roman', 'FontSize', 11, 'Location', 'southeast');
set(gca, 'FontName', 'Times New Roman', 'FontSize', 11);
grid on

% step pobuda 3
load('SISTEM_02_STEP_V_03.mat')
time = data.Time;
u_heater = data.U_heater;
u_fan = data.U_fan;
T_out = data.T_out;
Q_flow = data.Q_flow;

figure(3)

% Leva osa - temperatura
yyaxis left
plot(time, T_out, 'Color', [0 0.45 0.74], 'LineWidth', 1.2); 
ylabel('T_{out} [°C]', 'FontName', 'Times New Roman', 'FontSize', 12); 
% Desna osa - naponi
yyaxis right
plot(time, u_heater, 'Color', [0.85 0.33 0.10], 'LineWidth', 1.2);
hold on
plot(time, u_fan, 'Color', [0.5 0.1 0.1], 'LineWidth', 1.2);    
ylabel('U_{heater}, U_{fan} [V]', 'FontName', 'Times New Roman', 'FontSize', 12);
hold off

xlabel('t [s]', 'FontName', 'Times New Roman', 'FontSize', 12);
legend({'T_{out} [°C]', 'U_{heater} [V]', 'U_{fan} [V]'}, ...
    'FontName', 'Times New Roman', 'FontSize', 11, 'Location', 'southeast');
set(gca, 'FontName', 'Times New Roman', 'FontSize', 11);
grid on

% 
% figs = findobj('Type','figure'); % пронађи све отворене фигуре
% for f = figs'
%     set(f, 'Renderer', 'painters'); % чист векторски рендерер
%     name = sprintf('STEP_%02d.pdf', f.Number); % аутоматско име
%     exportgraphics(f.CurrentAxes, name, ...
%         'ContentType', 'vector', ...
%         'BackgroundColor', 'none');
% end

%% BPLR 

clear
close all
clc

% BPLR1
load('SISTEM_02_BPLR_V_01.mat')
time = data.Time;
u_heater = data.U_heater;
u_fan = data.U_fan;
T_out = data.T_out;
Q_flow = data.Q_flow;

figure(1)

% Leva osa - temperatura
yyaxis left
plot(time, T_out, 'Color', [0 0.45 0.74], 'LineWidth', 1.0); 
ylabel('T_{out} [°C]', 'FontName', 'Times New Roman', 'FontSize', 12); 
% Desna osa - naponi
yyaxis right
plot(time, u_heater, 'Color', [0.85 0.33 0.10], 'LineWidth',0.9);
hold on
plot(time, u_fan, 'Color', [0.5 0.1 0.1], 'LineWidth', 0.9);    
ylabel('U_{heater}, U_{fan} [V]', 'FontName', 'Times New Roman', 'FontSize', 12);
hold off

xlabel('t [s]', 'FontName', 'Times New Roman', 'FontSize', 12);
legend({'T_{out} [°C]', 'U_{heater} [V]', 'U_{fan} [V]'}, ...
    'FontName', 'Times New Roman', 'FontSize', 11, 'Location', 'southeast');
set(gca, 'FontName', 'Times New Roman', 'FontSize', 11);
grid on

% BPLR2
load('SISTEM_02_BPLR_V_02.mat')
time = data.Time;
u_heater = data.U_heater;
u_fan = data.U_fan;
T_out = data.T_out;
Q_flow = data.Q_flow;

figure(2)

% Leva osa - temperatura
yyaxis left
plot(time, T_out, 'Color', [0 0.45 0.74], 'LineWidth', 1.2); 
ylabel('T_{out} [°C]', 'FontName', 'Times New Roman', 'FontSize', 12); 
% Desna osa - naponi
yyaxis right
plot(time, u_heater, 'Color', [0.85 0.33 0.10], 'LineWidth', 1.2);
hold on
plot(time, u_fan, 'Color', [0.5 0.1 0.1], 'LineWidth', 1.2);    
ylabel('U_{heater}, U_{fan} [V]', 'FontName', 'Times New Roman', 'FontSize', 12);
hold off

xlabel('t [s]', 'FontName', 'Times New Roman', 'FontSize', 12);
legend({'T_{out} [°C]', 'U_{heater} [V]', 'U_{fan} [V]'}, ...
    'FontName', 'Times New Roman', 'FontSize', 11, 'Location', 'southeast');
set(gca, 'FontName', 'Times New Roman', 'FontSize', 11);
grid on

% BPLR3
load('SISTEM_02_BPLR_V_03.mat')
time = data.Time;
u_heater = data.U_heater;
u_fan = data.U_fan;
T_out = data.T_out;
Q_flow = data.Q_flow;

figure(3)

% Leva osa - temperatura
yyaxis left
plot(time, T_out, 'Color', [0 0.45 0.74], 'LineWidth', 1.2); 
ylabel('T_{out} [°C]', 'FontName', 'Times New Roman', 'FontSize', 12); 
% Desna osa - naponi
yyaxis right
plot(time, u_heater, 'Color', [0.85 0.33 0.10], 'LineWidth', 1.2);
hold on
plot(time, u_fan, 'Color', [0.5 0.1 0.1], 'LineWidth', 1.2);    
ylabel('U_{heater}, U_{fan} [V]', 'FontName', 'Times New Roman', 'FontSize', 12);
hold off

xlabel('t [s]', 'FontName', 'Times New Roman', 'FontSize', 12);
legend({'T_{out} [°C]', 'U_{heater} [V]', 'U_{fan} [V]'}, ...
    'FontName', 'Times New Roman', 'FontSize', 11, 'Location', 'southeast');
set(gca, 'FontName', 'Times New Roman', 'FontSize', 11);
grid on


figs = findobj('Type','figure'); % пронађи све отворене фигуре
for f = figs'
    set(f, 'Renderer', 'painters'); % чист векторски рендерер
    name = sprintf('BPLR_%02d.pdf', f.Number); % аутоматско име
    exportgraphics(f.CurrentAxes, name, ...
        'ContentType', 'vector', ...
        'BackgroundColor', 'none');
end

%% PRBS 


clear
close all
clc

% PRBS1
load('SISTEM_02_PRBS_V_01.mat')
time = data.Time;
u_heater = data.U_heater;
u_fan = data.U_fan;
T_out = data.T_out;
Q_flow = data.Q_flow;

figure(1)

% Leva osa - temperatura
yyaxis left
plot(time, T_out, 'Color', [0 0.45 0.74], 'LineWidth', 1.2); 
ylabel('T_{out} [°C]', 'FontName', 'Times New Roman', 'FontSize', 12); 
% Desna osa - naponi
yyaxis right
plot(time, u_heater, 'Color', [0.85 0.33 0.10], 'LineWidth', 1.2);
hold on
plot(time, u_fan, 'Color', [0.5 0.1 0.1], 'LineWidth', 1.2);    
ylabel('U_{heater}, U_{fan} [V]', 'FontName', 'Times New Roman', 'FontSize', 12);
hold off

xlabel('t [s]', 'FontName', 'Times New Roman', 'FontSize', 12);
legend({'T_{out} [°C]', 'U_{heater} [V]', 'U_{fan} [V]'}, ...
    'FontName', 'Times New Roman', 'FontSize', 11, 'Location', 'southeast');
set(gca, 'FontName', 'Times New Roman', 'FontSize', 11);
grid on

% PRBS2
load('SISTEM_02_PRBS_V_02.mat')
time = data.Time;
u_heater = data.U_heater;
u_fan = data.U_fan;
T_out = data.T_out;
Q_flow = data.Q_flow;

figure(2)

% Leva osa - temperatura
yyaxis left
plot(time, T_out, 'Color', [0 0.45 0.74], 'LineWidth', 1.2); 
ylabel('T_{out} [°C]', 'FontName', 'Times New Roman', 'FontSize', 12); 
% Desna osa - naponi
yyaxis right
plot(time, u_heater, 'Color', [0.85 0.33 0.10], 'LineWidth', 1.2);
hold on
plot(time, u_fan, 'Color', [0.5 0.1 0.1], 'LineWidth', 1.2);    
ylabel('U_{heater}, U_{fan} [V]', 'FontName', 'Times New Roman', 'FontSize', 12);
hold off

xlabel('t [s]', 'FontName', 'Times New Roman', 'FontSize', 12);
legend({'T_{out} [°C]', 'U_{heater} [V]', 'U_{fan} [V]'}, ...
    'FontName', 'Times New Roman', 'FontSize', 11, 'Location', 'southeast');
set(gca, 'FontName', 'Times New Roman', 'FontSize', 11);
grid on

% PRBS3
load('SISTEM_02_PRBS_V_03.mat')
time = data.Time;
u_heater = data.U_heater;
u_fan = data.U_fan;
T_out = data.T_out;
Q_flow = data.Q_flow;

figure(3)

% Leva osa - temperatura
yyaxis left
plot(time, T_out, 'Color', [0 0.45 0.74], 'LineWidth', 1.2); 
ylabel('T_{out} [°C]', 'FontName', 'Times New Roman', 'FontSize', 12); 
% Desna osa - naponi
yyaxis right
plot(time, u_heater, 'Color', [0.85 0.33 0.10], 'LineWidth', 1.2);
hold on
plot(time, u_fan, 'Color', [0.5 0.1 0.1], 'LineWidth', 1.2);    
ylabel('U_{heater}, U_{fan} [V]', 'FontName', 'Times New Roman', 'FontSize', 12);
hold off

xlabel('t [s]', 'FontName', 'Times New Roman', 'FontSize', 12);
legend({'T_{out} [°C]', 'U_{heater} [V]', 'U_{fan} [V]'}, ...
    'FontName', 'Times New Roman', 'FontSize', 11, 'Location', 'southeast');
set(gca, 'FontName', 'Times New Roman', 'FontSize', 11);
grid on

% PRBS4
load('SISTEM_02_PRBS_V_04.mat')
time = data.Time;
u_heater = data.U_heater;
u_fan = data.U_fan;
T_out = data.T_out;
Q_flow = data.Q_flow;

figure(4)

% Leva osa - temperatura
yyaxis left
plot(time, T_out, 'Color', [0 0.45 0.74], 'LineWidth', 1.2); 
ylabel('T_{out} [°C]', 'FontName', 'Times New Roman', 'FontSize', 12); 
% Desna osa - naponi
yyaxis right
plot(time, u_heater, 'Color', [0.85 0.33 0.10], 'LineWidth', 1.2);
hold on
plot(time, u_fan, 'Color', [0.5 0.1 0.1], 'LineWidth', 1.2);    
ylabel('U_{heater}, U_{fan} [V]', 'FontName', 'Times New Roman', 'FontSize', 12);
hold off

xlabel('t [s]', 'FontName', 'Times New Roman', 'FontSize', 12);
legend({'T_{out} [°C]', 'U_{heater} [V]', 'U_{fan} [V]'}, ...
    'FontName', 'Times New Roman', 'FontSize', 11, 'Location', 'southeast');
set(gca, 'FontName', 'Times New Roman', 'FontSize', 11);
grid on

figs = findobj('Type','figure'); % пронађи све отворене фигуре
for f = figs'
    set(f, 'Renderer', 'painters'); % чист векторски рендерер
    name = sprintf('PRBS_%02d.pdf', f.Number); % аутоматско име
    exportgraphics(f.CurrentAxes, name, ...
        'ContentType', 'vector', ...
        'BackgroundColor', 'none');
end