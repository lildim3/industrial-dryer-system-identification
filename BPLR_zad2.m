clear;
close all;
clc;
%% Ucitavanje
load("SISTEM_02_BPLR_V_03.mat");
T_orig = data.Time(2) - data.Time(1);

% figure;
% hold on;
% title('SISTEM\_02\_PRBS\_V\_03.mat')
% xlabel('t[s]')
% 
% yyaxis right
% ylabel('U_{heater},U_{fan}[V]')
% plot(data.Time,data.U_heater,'-k');
% plot(data.Time,data.U_fan,'--k');
% 
% yyaxis left
% ylabel('T_{out} [°C]')
% plot(data.Time,data.T_out)
% 
% legend('T_{out}','U_{heater}','U_{fan}')
%% Pronalazenje odgovarajuce periode odabiranja i vremenskog kasnjenja
t_idx_start = find(data.Time>=150,1,"first"); % nalazenje odgovarajucih trenutaka
t_idx_end = find(data.Time<=162.54,1,"last");

Tout_start = data.T_out(t_idx_start); % temperature u tim trenucima
Tout_end = data.T_out(t_idx_end);

delta_Tout = Tout_end - Tout_start; % promene temperature i vremena
delta_t = data.Time(t_idx_end) - data.Time(t_idx_start);

Tout_new = data.T_out(t_idx_start:t_idx_end); % temperatura i vreme u gledanom intervalu
Time_new = data.Time(t_idx_start:t_idx_end)-data.Time(t_idx_start);

idx10 = find(Tout_new <= Tout_start + 0.1*delta_Tout,1,"last"); % mesta bitnih tacaka
idx63 = find(Tout_new >= Tout_start + 0.632*delta_Tout,1,"first");
idx90 = find(Tout_new >= Tout_start + 0.90*delta_Tout,1,"first");

t_rise = Time_new(idx90) - Time_new(idx10); % vreme uspona
Ts_approx = t_rise/10; % okvir za novu periodu odabiranja
dec_fact = floor(Ts_approx/T_orig); % decimacija
Ts = dec_fact*T_orig; % nova perioda odabiranja
%% Pododabiranje i filtriranje podataka
time = data.Time(1:dec_fact:end); % pododabrana vremenska osa
heater = data.U_heater(1:dec_fact:end); % pododabran napon grejaca
fan = data.U_fan(1:dec_fact:end); % pododabran napon na ventilatoru
temp = data.T_out(1:dec_fact:end); % pododabrana temperatura
temp_filt = movmean(temp,5); % filtrirana merenja temperature

% figure;
% hold on;
% title('Podaci nakon pododabiranja i filtriranja')
% xlabel('t[s]')
% 
% yyaxis right
% ylabel('U_{heater},U_{fan}[V]')
% plot(time,heater,'-k');
% plot(time,fan,'--k');
% 
% yyaxis left
% ylabel('T_{out} [°C]')
% plot(time,temp,'-r')
% plot(time,temp_filt,'-b','LineWidth',1)

legend('temp','temp\_filt','U_{heater}','U_{fan}')
%% Linearizacija oko radne tacke
temp_r = mean(temp); % iz vizuelne inspekcije
heater_r = mean(heater); % donji naponski nivo grejaca
fan_r = mean(fan); % donji naponski nivo ventilatora
%% ARX1 model: y(k) + a1y(k-1) = b11uh(k-1) + b21uf(k-1) + e(k)
%% ARX1 LLS 

fi1 = -(temp_filt(1:end-1) - temp_r); % -y(k-1)
fi2 = heater(1:end-1) - heater_r; % u1(k-1)
fi3 = fan(1:end-1) - fan_r; % u2(k-1)
Fi = [fi1 fi2 fi3];
Y = temp_filt(2:end)-temp_r;

Teta_arx1 = (Fi'*Fi)\(Fi'*Y); % Teta_arx_1 = [a1_1 b1h_1 b1f_1]';
a1_1 = Teta_arx1(1); 
b1h_1 = Teta_arx1(2); 
b1f_1 = Teta_arx1(3);

Gzh1 = tf([0 b1h_1], [1 a1_1], Ts);
Gzf1 = tf([0 b1f_1], [1 a1_1], Ts);
temp_sim = lsim(Gzh1, heater-heater_r, time) + ...
           lsim(Gzf1, fan-fan_r, time) + ... 
           temp_r;


figure; 
pzplot(Gzf1)
title('Pole-zero plot','FontName', 'Times New Roman', 'FontSize', 12);
xlabel('Real axis', 'FontName', 'Times New Roman', 'FontSize', 12);
ylabel('Imaginary axis', 'FontName', 'Times New Roman', 'FontSize', 12);
set(gcf, 'Renderer', 'painters'); 
exportgraphics(gca, 'BPLR_ARX1_LLS_fan_pzmap_descrete.pdf', ...
    'ContentType', 'vector', ...
    'BackgroundColor', 'none');

figure; 
pzplot(Gzh1)
title('Pole-zero plot','FontName', 'Times New Roman', 'FontSize', 12);
xlabel('Real axis', 'FontName', 'Times New Roman', 'FontSize', 12);
ylabel('Imaginary axis', 'FontName', 'Times New Roman', 'FontSize', 12);
set(gcf, 'Renderer', 'painters'); 
exportgraphics(gca, 'BPLR_ARX1_LLS_heater_pzmap_descrete.pdf', ...
    'ContentType', 'vector', ...
    'BackgroundColor', 'none');

%ARX1 LLS 
% figure;
% hold on;
% xlabel('t [s]', 'FontName', 'Times New Roman', 'FontSize', 12);
% yyaxis left
% ylabel('T_{out}[°C]')
% plot(time,temp_filt,'-b','LineWidth',1)
% plot(time,temp_sim,'-r','Linewidth',1)
% yyaxis right
% ylabel('U_{heater},U_{fan} [V]')
% plot(time,heater,'-k')
% plot(time,fan,'--k')
% legend({'T_{filt}' 'T_{sim}' 'U_{heater}' 'U_{fan}'}, ...
%  'FontName', 'Times New Roman', 'FontSize', 9, 'Location', 'northeast');
% set(gca, 'FontName', 'Times New Roman', 'FontSize', 9);
% set(gcf, 'Renderer', 'painters'); 
% exportgraphics(gca, 'ARX1_LLS.pdf', ...
%     'ContentType', 'vector', ...
%     'BackgroundColor', 'none');


%% ARX1 Kontinualni model
p_heater = -a1_1;
K_heater = b1h_1/(1+a1_1);
p_cont_heater = -log(p_heater)/Ts;
G_heater = tf(K_heater*p_cont_heater, [1 p_cont_heater]);

p_fan = -a1_1;
K_fan = b1f_1/(1+a1_1);
p_cont_fan = -log(p_fan)/Ts;
G_fan = tf(K_fan*p_cont_fan, [1 p_cont_fan]);

figure; 
pzplot(G_fan)
title('Pole-zero plot','FontName', 'Times New Roman', 'FontSize', 12);
xlabel('Real axis', 'FontName', 'Times New Roman', 'FontSize', 12);
ylabel('Imaginary axis', 'FontName', 'Times New Roman', 'FontSize', 12);
set(gcf, 'Renderer', 'painters'); 
exportgraphics(gca, 'BPLR_ARX1_LLS_fan_pzmap.pdf', ...
    'ContentType', 'vector', ...
    'BackgroundColor', 'none');

figure; 
pzplot(G_heater)
title('Pole-zero plot','FontName', 'Times New Roman', 'FontSize', 12);
xlabel('Real axis', 'FontName', 'Times New Roman', 'FontSize', 12);
ylabel('Imaginary axis', 'FontName', 'Times New Roman', 'FontSize', 12);
set(gcf, 'Renderer', 'painters'); 
exportgraphics(gca, 'BPLR_ARX1_LLS_heater_pzmap.pdf', ...
    'ContentType', 'vector', ...
    'BackgroundColor', 'none');

y_cont1 = lsim(G_heater, heater-heater_r, time) + lsim(G_fan, fan-fan_r, time) + temp_r;

% figure;
% hold on;
% title('Odziv kontinualnog ekvivalenta')
% xlabel('t[s]')
% ylabel('T[°C]')
% plot(time,temp_filt);
% plot(time,y_cont1);
% legend('merenja','model')
%% ARX1 Rekurzivni metod njmanjih kvadrata
% ro_vals = [0.999 0.996 0.95 0.9];
% N = length(time);
% Fi = zeros(3,N);
% for ro = ro_vals
%     Teta_arx1_rec = zeros(3,N); % na pocetku ce i biti [0 0 0]'
%     P = 100*eye(size(Teta_arx1_rec,1));
%     for k=2:N
%         fi1 = -(temp_filt(k-1)-temp_r);
%         fi2 = heater(k-1)-heater_r;
%         fi3 = fan(k-1)-fan_r;
%         Fi(:,k) = [fi1 fi2 fi3]; % Trenutni regresioni vektor 
%         e = (temp_filt(k)-temp_r) - Fi(:,k)'*Teta_arx1_rec(:,k-1); % Trenutna greska (e=y-y_procenjeno)
%         P = 1/ro*(P-P*Fi(:,k)*Fi(:,k)'*P/(ro+Fi(:,k)'*P*Fi(:,k))); % Trenutna matrica pojacanja P
%         K = P*Fi(:,k); % Trenutna matrica pojacanja K
%         Teta_arx1_rec(:,k) = Teta_arx1_rec(:,k-1) + K*e; % Trenutni vektor parametara
%     end
%     figure;
%     hold on;
%     title('Parametri modela kroz iteracije')
%     xlabel('Iteracije')
%     ylabel('Vrednosti parametara')
%     plot(Teta_arx1_rec(1,:),'-b','LineWidth',1)
%     yline(a1_1,'--b')
%     plot(Teta_arx1_rec(2,:),'-r','LineWidth',1)
%     yline(b1h_1,'--r')
%     plot(Teta_arx1_rec(3,:),'-k','LineWidth',1)
%     yline(b1f_1,'--k')
%     legend('a_{1,1}','a_{1,1}*','b_{1h,1}','b_{1h,1}*','b_{1f,1}','b_{1f,1}*')
% end

ro_vals = [0.950 0.970 0.990 0.995 1.000];   % promeni po želji
N = length(time);

% Boje da budu iste kroz sve subplote
col = lines(numel(ro_vals));

% Čuvanje trajektorija: za svaki ρ -> matrica 3xN (a1; b1h; b1f)
ThetaTraj = cell(numel(ro_vals),1);

for i = 1:numel(ro_vals)
    ro = ro_vals(i);
    Teta = zeros(3,N);             % [a1; b1h; b1f]
    P = 100*eye(3);

    for k = 2:N
        fi1 = -(temp_filt(k-1) - temp_r);
        fi2 =  (heater(k-1)   - heater_r);
        fi3 =  (fan(k-1)      - fan_r);
        phi = [fi1; fi2; fi3];

        yhat = phi.'*Teta(:,k-1);
        e    = (temp_filt(k) - temp_r) - yhat;

        P = (1/ro) * (P - (P*phi*phi.'*P) / (ro + phi.'*P*phi));
        K = P*phi;

        Teta(:,k) = Teta(:,k-1) + K*e;
    end

    ThetaTraj{i} = Teta;
end

% Crtanje: 3x1 – a1, b1h, b1f
t = 1:N;
figure; set(gcf,'Renderer','painters');
tiledlayout(3,1,'Padding','compact','TileSpacing','compact');

% --- a1 ---
ax1 = nexttile; hold on;
for i = 1:numel(ro_vals)
    plot(t, ThetaTraj{i}(1,:), 'LineWidth', 1, 'Color', col(i,:));
end
yline(a1_1, '--', 'HandleVisibility','off'); grid on
title('Konvergencija parametra a1','FontName','Times New Roman','FontSize',12);
xlabel('Broj odbiraka','FontName','Times New Roman'); 
ylabel('Parametar a1','FontName','Times New Roman');
set(gca,'FontName','Times New Roman','FontSize',10);
legend(compose('\\rho=%.3f', ro_vals), 'Location','best');  

% --- b1h ---
ax2 = nexttile; hold on;
for i = 1:numel(ro_vals)
    plot(t, ThetaTraj{i}(2,:), 'LineWidth', 1, 'Color', col(i,:));
end
yline(b1h_1, '--', 'HandleVisibility','off'); grid on
title('Konvergencija parametra b_{1h}','FontName','Times New Roman','FontSize',12);
xlabel('Broj odbiraka','FontName','Times New Roman'); 
ylabel('Parametar b1h','FontName','Times New Roman');
set(gca,'FontName','Times New Roman','FontSize',10);
% legend(compose('b_{1f}, \\rho=%.3f', ro_vals), 'Location','best');  

% --- b1f ---
ax3 = nexttile; hold on;
for i = 1:numel(ro_vals)
    plot(t, ThetaTraj{i}(3,:), 'LineWidth', 1, 'Color', col(i,:));
end
yline(b1f_1, '--', 'HandleVisibility','off'); grid on
title('Konvergencija parametra b_{1f}','FontName','Times New Roman','FontSize',12);
xlabel('Broj odbiraka','FontName','Times New Roman'); 
ylabel('Parametar b1f','FontName','Times New Roman');
set(gca,'FontName','Times New Roman','FontSize',10);
% legend(compose('b_{1h}, \\rho=%.3f', ro_vals), 'Location','best');

% (opciono) izvoz vektorski PDF sa providnom pozadinom
exportgraphics(gcf,'BPLR_konvergencija_ARX1_param.pdf', ...
   'ContentType','vector','BackgroundColor','none');
%% Poređenje greške predikcije za različite  (RLS ARX1) 
ro_vals = [0.950 0.970 0.990 0.995 1.000];   % "lambda" vrednosti
N = length(time);
win = 80;                                   % prozor za MA apsolutne greške
col = lines(numel(ro_vals));

figure; hold on; set(gcf,'Renderer','painters');
for i = 1:numel(ro_vals)
    ro = ro_vals(i);

    % inicijalizacija
    theta = zeros(3,1);          % [a1; b1h; b1f]
    P = 100*eye(3);
    e = zeros(N,1);              % 1-step ahead greška

    for k = 2:N
        % regresioni vektor phi(k) = [ -y(k-1); u_h(k-1); u_f(k-1) ]
        phi = [ -(temp_filt(k-1)-temp_r); ...
                  (heater(k-1)-heater_r); ...
                  (fan(k-1)-fan_r) ];

        yhat_k_km1 = phi.'*theta;                        % 1-step predikcija
        e(k) = (temp_filt(k)-temp_r) - yhat_k_km1;       % greška predikcije

        % RLS update sa zaboravom ro
        P = (1/ro)*(P - (P*phi*phi.'*P)/(ro + phi.'*P*phi));
        K = P*phi;
        theta = theta + K*e(k);
    end

    % MA apsolutne greške (kao na slici)
    mae_ma = movmean(abs(e), win);   % prozor od 'win' uzoraka
    plot(mae_ma, 'LineWidth', 1.5, 'Color', col(i,:));
end

% stil
grid on
xlim([0 1000])
% title('Poredjenje greske predikcije','FontName','Times New Roman','FontSize',12);
xlabel('Broj odbiraka','FontName','Times New Roman','FontSize',12);
ylabel(sprintf('MA apsolutne greske', win), ...
       'FontName','Times New Roman','FontSize',12);
set(gca,'FontName','Times New Roman','FontSize',10);

legend(compose('\\rho=%.3f', ro_vals), 'Location','northeast');
exportgraphics(gca, 'BPLR_ARX1_greskapredikcije.pdf', ...
    'ContentType', 'vector', ...
    'BackgroundColor', 'none');

% izvoz (opciono)
% exportgraphics(gca,'RLS_predikcija_MAabs.pdf','ContentType','vector','BackgroundColor','none');


%% ARX2 model: y(k) + a1y(k-1) + a2y(k-2) = b11uh(k-1) + b12uh(k-2) + b21uf(k-1) + b22uf(k-2) + e(k)
%% ARX2 LLS
fi1 = -(temp_filt(2:end-1)-temp_r);
fi2 = -(temp_filt(1:end-2)-temp_r);
fi3 = heater(2:end-1)-heater_r;
fi4 = heater(1:end-2)-heater_r;
fi5 = fan(2:end-1)-fan_r;
fi6 = fan(1:end-2)-fan_r;
Fi = [fi1 fi2 fi3 fi4 fi5 fi6];
Y = temp_filt(3:end)-temp_r;

Teta_arx2 = (Fi'*Fi)\(Fi'*Y); % Teta_arx2 = [a1_2 a2_2 b1h_2 b2h_2 b1f_2 b2f_2]';
a1_2 = Teta_arx2(1); a2_2 = Teta_arx2(2);
b1h_2 = Teta_arx2(3); b2h_2 = Teta_arx2(4); 
b1f_2 = Teta_arx2(5); b2f_2 = Teta_arx2(6);


Gzh2 = tf([0 b1h_2 b2h_2], [1 a1_2 a2_2], Ts);
Gzf2 = tf([0 b1f_2 b2f_2], [1 a1_2 a2_2], Ts);
temp_sim = lsim(Gzh2, heater-heater_r, time) +...
           lsim(Gzf2, fan-fan_r, time) +...
           temp_r;
figure; 
pzplot(Gzh2)
title('Pole-zero plot','FontName', 'Times New Roman', 'FontSize', 12);
xlabel('Real axis', 'FontName', 'Times New Roman', 'FontSize', 12);
ylabel('Imaginary axis', 'FontName', 'Times New Roman', 'FontSize', 12);
set(gcf, 'Renderer', 'painters'); 
exportgraphics(gca, 'BPLR_ARX2_LLS_heater_pzmap_descrete.pdf', ...
    'ContentType', 'vector', ...
    'BackgroundColor', 'none');

figure; 
pzplot(Gzf2)
title('Pole-zero plot','FontName', 'Times New Roman', 'FontSize', 12);
xlabel('Real axis', 'FontName', 'Times New Roman', 'FontSize', 12);
ylabel('Imaginary axis', 'FontName', 'Times New Roman', 'FontSize', 12);
set(gcf, 'Renderer', 'painters'); 
exportgraphics(gca, 'BPLR_ARX2_LLS_fan_pzmap_descrete.pdf', ...
    'ContentType', 'vector', ...
    'BackgroundColor', 'none');


% figure;
% hold on;
% title('ARX2 model')
% xlabel('t[s]')
% 
% yyaxis left
% ylabel('T_{out}[°C]')
% plot(time,temp_filt,'-b','LineWidth',1)
% plot(time,temp_sim,'-r','Linewidth',1)
% 
% yyaxis right
% ylabel('U_{heater},U_{fan} [V]')
% plot(time,heater,'-k')
% plot(time,fan,'--k')
% 
% legend('tempFilt','tempSim','heater','fan')

%% COMPARISON: ARX1 vs ARX2 (čisto i robusno)
% Ubaci odmah posle:  legend('tempFilt','tempSim','heater','fan')

% 1) iddata sa filtriranim/pododabranim signalima oko radne tačke
z = iddata( ...
    temp_filt - temp_r, ...
    [heater - heater_r, fan - fan_r], ...
    Ts);

% 2) ARX1 kao idpoly (MISO)
A1 = [1 a1_1];
B1 = { [0 b1h_1], [0 b1f_1] };
m_arx1 = idpoly(A1, B1, [], [], [], Ts);

% 3) ARX2 kao idpoly (MISO)
A2 = [1 a1_2 a2_2];
B2 = { [0 b1h_2 b2h_2], [0 b1f_2 b2f_2] };
m_arx2 = idpoly(A2, B2, [], [], [], Ts);

% (opciono: imena signala)
m_arx1.InputName = {'U_heater','U_fan'};  m_arx1.OutputName = {'T_out'};
m_arx2.InputName = {'U_heater','U_fan'};  m_arx2.OutputName = {'T_out'};
z.InputName      = {'U_heater','U_fan'};  z.OutputName      = {'T_out'};

% 4) Uporedi (bez dodatних opcija, bez čitanja fit-a)
figure;
compare(z, m_arx1, m_arx2);

% 5) Stil i eksport (ostaje bezbedno)
title('Simulated Response Comparison','FontName','Times New Roman','FontSize',12);
xlabel('Time','FontName','Times New Roman','FontSize',12);
ylabel('Amplitude','FontName','Times New Roman','FontSize',12);
set(gca,'FontName','Times New Roman','FontSize',10);
set(gcf,'Renderer','painters');
exportgraphics(gca,'BPLR_compare_ARX1_vs_ARX2.pdf', ...
    'ContentType','vector','BackgroundColor','none');


%% ARX2 Kontinualni model
p_heater_2 = pole(Gzh2);
z_heater_2 = zero(Gzh2);
Gs_heater_2 = d2c(Gzh2,'zoh');

p_cont_heater_2 = pole(Gs_heater_2);
z_cont_heater_2 = zero(Gs_heater_2);
K_cont_heater_2 = evalfr(Gs_heater_2,0);
T_cont_heater_2 = -real(p_cont_heater_2(1));

p_fan_2 = pole(Gzf2);
z_fan_2 = zero(Gzf2);
Gs_fan_2 = d2c(Gzf2,'zoh');

p_cont_fan_2 = pole(Gs_fan_2);
z_cont_fan_2 = zero(Gs_fan_2);
K_cont_fan_2 = evalfr(Gs_fan_2,0);
T_cont_fan_2 = -real(p_cont_fan_2(1));

y_cont2 = lsim(Gs_heater_2, heater-heater_r, time) +...
           lsim(Gs_fan_2, fan-fan_r, time) +...
           temp_r;

figure;
hold on;
title('Odziv kontinualnog ekvivalenta')
xlabel('t[s]')
ylabel('T[°C]')
plot(time,temp_filt);
plot(time,y_cont2);
legend('merenja','model')

figure; 
pzplot(Gs_fan_2)
title('Pole-zero plot','FontName', 'Times New Roman', 'FontSize', 12);
xlabel('Real axis', 'FontName', 'Times New Roman', 'FontSize', 12);
ylabel('Imaginary axis', 'FontName', 'Times New Roman', 'FontSize', 12);
set(gcf, 'Renderer', 'painters'); 
exportgraphics(gca, 'BPLR_ARX2_LLS_fan_pzmap.pdf', ...
    'ContentType', 'vector', ...
    'BackgroundColor', 'none');

figure; 
pzplot(Gs_heater_2)
title('Pole-zero plot','FontName', 'Times New Roman', 'FontSize', 12);
xlabel('Real axis', 'FontName', 'Times New Roman', 'FontSize', 12);
ylabel('Imaginary axis', 'FontName', 'Times New Roman', 'FontSize', 12);
set(gcf, 'Renderer', 'painters'); 
exportgraphics(gca, 'BPLR_ARX2_LLS_heater_pzmap.pdf', ...
    'ContentType', 'vector', ...
    'BackgroundColor', 'none');

% %% ARX2 Rekurzivni metod njmanjih kvadrata
% %ro_vals = [0.9396];
% ro_vals = [0.999 0.99 0.98 0.945];
% N = length(time);
% % Fi = zeros(6,N);
% % for ro = ro_vals
% %     Teta_arx2_rec = zeros(6,N); % na pocetku ce i biti [0 0 0]'
% %     P = 100*eye(size(Teta_arx2_rec,1));
% %     for k=3:N
% %         fi1 = -(temp_filt(k-1)-temp_r);
% %         fi2 = -(temp_filt(k-2)-temp_r);
% %         fi3 = heater(k-1)-heater_r;
% %         fi4 = heater(k-2)-heater_r;
% %         fi5 = fan(k-1)-fan_r;
% %         fi6 = fan(k-2)-fan_r;
% %         Fi(:,k) = [fi1 fi2 fi3 fi4 fi5 fi6]; % Trenutni regresioni vektor 
% %         e = (temp_filt(k)-temp_r) - Fi(:,k)'*Teta_arx2_rec(:,k-1); % Trenutna greska (e=y-y_procenjeno)
% %         P = 1/ro*(P-P*Fi(:,k)*Fi(:,k)'*P/(ro+Fi(:,k)'*P*Fi(:,k))); % Trenutna matrica pojacanja P
% %         K = P*Fi(:,k); % Trenutna matrica pojacanja K
% %         Teta_arx2_rec(:,k) = Teta_arx2_rec(:,k-1) + K*e; % Trenutni vektor parametara
% %     end
% %     figure;
% %     hold on;
% %     plot(Teta_arx2_rec(1,:),'-b','LineWidth',1)
% %     yline(a1_2,'--b')
% %     plot(Teta_arx2_rec(2,:),'-r','LineWidth',1)
% %     yline(a2_2,'--r')
% %     plot(Teta_arx2_rec(3,:),'-g','LineWidth',1)
% %     yline(b1h_2,'--g')
% %     plot(Teta_arx2_rec(4,:),'-m','LineWidth',1)
% %     yline(b2h_2,'--m')
% %     plot(Teta_arx2_rec(5,:),'-c','LineWidth',1)
% %     yline(b1f_2,'--c')
% %     plot(Teta_arx2_rec(6,:),'-k','LineWidth',1)
% %     yline(b2f_2,'-k')
% %     legend('a1\_2','a1\_2*','a2\_2','a2\_2*',...
% %            'b1h\_2','b1h\_2*','b2h\_2','b2h\_2*',...
% %            'b1f\_2','b1f\_2*','b2f\_2','b2f\_2*')
% % end
%% ARX2 Rekurzivni metod najmanjih kvadrata – konvergencija parametara (isti stil kao ARX1)
% koristi iste ro vrednosti i isti vizuelni stil kao ARX1
ro_vals = [0.950 0.970 0.990 0.995 1.000];   % po želji uskladi sa ARX1 dela
N = length(time);

col = lines(numel(ro_vals));     % konzistentne boje kroz panele
ThetaTraj2 = cell(numel(ro_vals),1);  % za svaki rho: matrica 6xN

for i = 1:numel(ro_vals)
    ro = ro_vals(i);
    Teta = zeros(6,N);           % [a1; a2; b1h; b2h; b1f; b2f]
    P = 100*eye(6);

    for k = 3:N
        fi1 = -(temp_filt(k-1)-temp_r);
        fi2 = -(temp_filt(k-2)-temp_r);
        fi3 =  (heater(k-1)-heater_r);
        fi4 =  (heater(k-2)-heater_r);
        fi5 =  (fan(k-1)   -fan_r);
        fi6 =  (fan(k-2)   -fan_r);
        phi = [fi1; fi2; fi3; fi4; fi5; fi6];

        yhat = phi.'*Teta(:,k-1);
        e    = (temp_filt(k)-temp_r) - yhat;

        P = (1/ro) * (P - (P*phi*phi.'*P) / (ro + phi.'*P*phi));
        K = P*phi;
        Teta(:,k) = Teta(:,k-1) + K*e;
    end

    ThetaTraj2{i} = Teta;
end

% Crtanje 6 panela: a1, a2, b1h, b2h, b1f, b2f
t = 1:N;
figure; set(gcf,'Renderer','painters');
tiledlayout(3,2,'Padding','compact','TileSpacing','compact');

names = {'a_1','a_2','b_{1h}','b_{2h}','b_{1f}','b_{2f}'};
LLS_star = [a1_2, a2_2, b1h_2, b2h_2, b1f_2, b2f_2];  % LLS referentne vrednosti

for p = 1:6
    ax = nexttile; hold on;
    for i = 1:numel(ro_vals)
        plot(t, ThetaTraj2{i}(p,:), 'LineWidth', 1, 'Color', col(i,:));
    end
    yline(LLS_star(p),'--','HandleVisibility','off');
    grid on
    xlim([0 1000])
    title(sprintf('Konvergencija parametra %s', names{p}), 'FontName','Times New Roman','FontSize',12);
    xlabel('Broj odbiraka','FontName','Times New Roman');
    ylabel(sprintf('Parametar %s', names{p}),'FontName','Times New Roman');
    set(gca,'FontName','Times New Roman','FontSize',10);
    
   
end
legend(compose('\\rho=%.3f', ro_vals), 'Location','southeast');

% izvoz vektorski PDF sa providnom pozadinom
exportgraphics(gcf,'BPLR_konvergencija_ARX2_param.pdf', ...
   'ContentType','vector','BackgroundColor','none');








%% ARX2: poređenje greške predikcije za različite rho (RLS, 1-step ahead)
ro_vals = [0.950 0.970 0.990 0.995 1.000];   % uskladi sa ARX1 ako želiš
N = length(time);
if ~exist('win','var') || isempty(win), win = 80; end   % prozor za MA aps. grešku
col = lines(numel(ro_vals));

figure; hold on; set(gcf,'Renderer','painters');

for i = 1:numel(ro_vals)
    ro = ro_vals(i);

    % inicijalizacija
    theta = zeros(6,1);        % [a1; a2; b1h; b2h; b1f; b2f]
    P = 100*eye(6);
    e = zeros(N,1);            % 1-step ahead greška

    for k = 3:N
        % phi(k) = [ -y(k-1); -y(k-2); u_h(k-1); u_h(k-2); u_f(k-1); u_f(k-2) ]
        phi = [ -(temp_filt(k-1)-temp_r); ...
                -(temp_filt(k-2)-temp_r); ...
                 (heater(k-1)-heater_r); ...
                 (heater(k-2)-heater_r); ...
                 (fan(k-1)   -fan_r);   ...
                 (fan(k-2)   -fan_r)   ];

        % 1-step ahead predikcija i greška
        yhat_k_km1 = phi.'*theta;
        e(k) = (temp_filt(k)-temp_r) - yhat_k_km1;

        % RLS update sa faktorom zaborava rho
        P = (1/ro) * (P - (P*phi*phi.'*P) / (ro + phi.'*P*phi));
        K = P*phi;
        theta = theta + K*e(k);
    end

    % klizni MA apsolutne greške (isti prikaz kao ARX1)
    mae_ma = movmean(abs(e), win);
    plot(mae_ma, 'LineWidth', 1.5, 'Color', col(i,:));
end

grid on
xlim([0 min(N,1000)])   % po potrebi prilagodi
xlabel('Broj odbiraka','FontName','Times New Roman','FontSize',12);
ylabel(sprintf('MA apsolutne greske (prozor = %d)', win), ...
       'FontName','Times New Roman','FontSize',12);
set(gca,'FontName','Times New Roman','FontSize',10);

lgd = legend(compose('\\rho=%.3f', ro_vals), 'Location','northeast');
% lgd.Box = 'off';

exportgraphics(gca, 'BPLR_ARX2_greskapredikcije.pdf', ...
    'ContentType','vector','BackgroundColor','none');
