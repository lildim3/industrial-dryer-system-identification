clear
close all
clc

load('SISTEM_02_STEP_V_03.mat')
time = data.Time;
u_heater = data.U_heater;
u_fan = data.U_fan;
T_out = data.T_out;
Q_flow = data.Q_flow;

figure(3)

% plot(time, T_out, 'Color', [0 0.45 0.74], 'LineWidth', 1.0); 
% ylabel('T_{out} [°C]', 'FontName', 'Times New Roman', 'FontSize', 12); 
% xlim([90 120]);
% xlabel('t [s]', 'FontName', 'Times New Roman', 'FontSize', 12);
% legend({'T_{out} [°C]'}, ...
%     'FontName', 'Times New Roman', 'FontSize', 11, 'Location', 'southeast');
% set(gca, 'FontName', 'Times New Roman', 'FontSize', 11);
% grid on

Ts = 0.5;  
T_out_new = T_out(1:5:end);
time_new = time(1:5:end);
n  = 10;                

% Moving average filtriranje
T_out_filt = movmean(T_out_new, n);

% Prikaz rezultata
figure
plot(time_new, T_out_new, 'Color', [0.6 0.6 0.6], 'LineWidth', 1.0)
hold on
plot(time_new, T_out_filt, 'b', 'LineWidth', 2)
grid on
xlabel('t [s]', 'FontName', 'Times New Roman', 'FontSize', 12)
ylabel('T_{out} [°C]', 'FontName', 'Times New Roman', 'FontSize', 12)
legend('Originalni signal', 'Filtrirani signal', 'Location', 'southeast')
% title(['Filtriranje signala - prozor n = ', num2str(n)], 'FontName', 'Times New Roman', 'FontSize', 12)
set(gca, 'FontName', 'Times New Roman', 'FontSize', 11)
xlim([90 120])



% figs = findobj('Type','figure'); 
% for f = figs'
%     set(f, 'Renderer', 'painters'); 
%     name = sprintf('STEP_%02d.pdf', f.Number); 
%     exportgraphics(f.CurrentAxes, name, ...
%         'ContentType', 'vector', ...
%         'BackgroundColor', 'none');
% end

delta_y  =  3.34-3.1;
delta_x = 1;
K = delta_y/delta_x;
tau = 3.5-0.95;
L = 100.95 - 100;

nk = L/Ts;
a1 = -exp(-Ts/tau);
b1 = K*(1+a1);