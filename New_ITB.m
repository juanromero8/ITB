clear all; close all; clc;
%% cargas datos
delimiterIn = ',';
headerlinesIn = 0;
% 

dat_mano = importdata('data2_Daniel_Junio 9.txt',delimiterIn,headerlinesIn);
dat_pie = importdata('data1_Daniel_Junio 9.txt',delimiterIn,headerlinesIn);

% dat_mano = importdata('Romaldo2_Mano_Derecho_20230912-11_11_21_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Romaldo2_Pie_Derecho_20230912-11_11_21_AM.txt',delimiterIn,headerlinesIn);

% dat_mano = importdata('Je_Mano_der_20230927-10_36_24_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Je_Pie_der_20230927-10_36_24_AM.txt',delimiterIn,headerlinesIn);

% dat_mano = importdata('JM_Mano_derecho_20230919-01_44_58_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('JM_Pie_derecho_20230919-01_44_58_PM.txt',delimiterIn,headerlinesIn);

% dat_mano = importdata('JF4_Mano_der_20230921-10_37_46_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('JF4_Pie_der_20230921-10_37_46_AM.txt',delimiterIn,headerlinesIn);
 
% dat_mano = importdata('JF4_Mano_der_20230921-10_37_46_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('JF4_Pie_der_20230921-10_37_46_AM.txt',delimiterIn,headerlinesIn);
% % % Filtro de datos
%Mano
time_mano = dat_mano(:,1);
ECG_mano = dat_mano(:,2);
PPG_mano = dat_mano(:,3);
F = 1/mean(diff(time_mano));
F = round(F);

% LD = 30.2;
% LI = 32.3;
LD = 5;
LI = 55;

time_mano = time_mano(F*LD:(F*LI));
filterECG_mano = highpass(ECG_mano,0.55,F);
filterECG_mano = filterECG_mano(F*LD:(F*LI));
filterPPG_mano = (highpass(PPG_mano,0.45,F)*(-1));
filterPPG_mano = filterPPG_mano(F*LD:(F*LI));


%Pie
time_pie = dat_pie(:,1);
PPG_pie = dat_pie(:,2);
Fpie = 1/mean(diff(time_pie));
Fpie = round(Fpie);
time_pie = time_pie(Fpie*LD:(Fpie*LI));
filterPPG_pie = (highpass(PPG_pie,0.45,Fpie)*(-1));
filterPPG_pie = filterPPG_pie(Fpie*LD:(Fpie*LI));

time_pie_inicio = time_pie(1);
time_pie = time_pie - time_pie_inicio;

time_mano_inicio = time_mano(1);
time_mano = time_mano - time_mano_inicio;

w = smoothdata(filterECG_mano,'movmean');
% ecg = w/1000;

x = smoothdata(filterECG_mano,'movmean','SmoothingFactor',0.25,'SamplePoints',time_mano);
y = smoothdata(filterPPG_mano,'lowess','SmoothingFactor',0.25,'SamplePoints',time_mano);
z = smoothdata(filterPPG_pie,'lowess','SmoothingFactor',0.35,'SamplePoints',time_pie);
% z1 = smoothdata(filterPPG_pie,'lowess','SmoothingFactor',0.35,'SamplePoints',time_pie);
der = diff(x);
%% ECG
w = w/1000; %Normaliza el valor de la amplitud en voltios (V)
tm = time_mano(1:end-1); %Vector de tiempo
wt = modwt(w,4,'sym4'); %4-level undecimatd DWT utilizando sym4 (Descomposición de la señal en los 4 coeficientes)
wtrec = zeros(size(wt));
wtrec(2:4,:) = wt(2:4,:); %Se obtiene el resultado de la descomposición correspondiente a los coeficientes d2 y d4
v = imodwt(wtrec,'sym4');%Se reconstruye la señal con lo correspondiente a los coeficientes d2 y d4
v = abs(v).^2; %Cuadrado de la magnitud de la señal
% v = abs(v);
filterder = lowpass(v,0.15, F);
avg = mean(v); %La media del cuadrado de la magnitud se usa como límite para la identificación de los picos de la señal
[Rpeaks,locs] = findpeaks(v(1:end-1),tm,'MinPeakHeight',4*avg,'MinPeakDistance',0.150); %3*avg  ----  0.150

%HR
nohb = length(locs); %Número de pulsos
timelimit = length(der)/F;
HR = (nohb*60)/timelimit;
tss = HR/60;
tss = 1 / tss;
tss = tss - (tss*0.15);

%% PPG mano
filterPPG_mano = filterPPG_mano/1000;
y = y/1000;
wname = 'sym4';
level = 5;
sorh = 's';
thr = 4.5;
[sigden_1,~,~,perf0,perfl2] = wdencmp('gbl',filterPPG_mano,wname,level,thr,sorh,1);
% [sigden_1,~,~,perf0,perfl2] = wdencmp('gbl',y,wname,level,thr,sorh,1);
%res = filterPPG_mano - sigden_1;

%% PPG pie
filterPPG_pie = filterPPG_pie/100;
z = z/100;
wname2 = 'sym4';
level2 = 5;
sorh2 = 's';
thr2 = 4.5;
[sigden_2,~,~,perf1,perfl3] = wdencmp('gbl',filterPPG_pie,wname2,level2,thr2,sorh2,1);
% res1 = filterPPG_pie - sigden_2;

%% Picos mano
[pks_ppg,locs_ppg]=findpeaks(y,time_mano,'MinPeakDistance',tss-0.1);
figure(1)
plot(tm,(v(1:end-1)/10))
hold on
plot(locs,Rpeaks/10,'v','markerfacecolor',[0 0.4470 0.7410],'MarkerEdgeColor',[0 0.4470 0.7410]);
axis tight
hold on
% plot(time_mano, y/10, 'Color',[0.8500 0.3250 0.0980])
plot(time_mano, y/10,'r')
hold on
plot(locs_ppg,pks_ppg/10,'v','MarkerEdgeColor',[1 0 0],'MarkerFaceColor',[1 0 0]);
ylim([min((y/10)-0.1) max((v/10)+0.1)])
legend('ECG','R peaks','PPG','S peaks')
xlabel('Time(seconds)')
ylabel('Amplitude')
%title('Mano');

%Español
% [pks_ppg,locs_ppg]=findpeaks(y,time_mano,'MinPeakDistance',tss-0.1);
% figure(2)
% plot(tm,(v(1:end-1)/10))
% hold on
% plot(locs,Rpeaks/10,'v','markerfacecolor',[0 0.4470 0.7410],'MarkerEdgeColor',[0 0.4470 0.7410]);
% axis tight
% hold on
% % plot(time_mano, y/10, 'Color',[0.8500 0.3250 0.0980])
% plot(time_mano, y/10,'r')
% hold on
% plot(locs_ppg,pks_ppg/10,'v','MarkerEdgeColor',[1 0 0],'MarkerFaceColor',[1 0 0]);
% ylim([min((y/10)-0.1) max((v/10)+0.1)])
% legend('ECG','Picos R','PPG','Picos S')
% xlabel('Tiempo(segundos)')
% ylabel('Amplitud')

%% Picos pie
[pks_ppg_pie,locs_ppg_pie]=findpeaks(z,time_pie,'MinPeakDistance',tss-0.1);
figure(3)
plot(tm,(v(1:end-1)/10))
hold on
plot(locs,Rpeaks/10,'v','markerfacecolor',[0 0.4470 0.7410],'MarkerEdgeColor',[0 0.4470 0.7410]);
axis tight
hold on
% plot(time_mano, y/10, 'Color',[0.8500 0.3250 0.0980])
plot(time_pie, z/10,'r')
hold on
plot(locs_ppg_pie,pks_ppg_pie/10,'v','MarkerEdgeColor',[1 0 0],'MarkerFaceColor',[1 0 0]);
ylim([min((z/10)-0.05) max((v/10)+0.1)])
% xlim([min(time_pie) max(tm)])
legend('ECG','R peaks','PPG','S peaks')
xlabel('Time(seconds)')
ylabel('Amplitude')
%title('Mano');

% Español
% [pks_ppg_pie,locs_ppg_pie]=findpeaks(z,time_pie,'MinPeakDistance',tss-0.1);
% figure(4)
% plot(tm,(v(1:end-1)/10))
% hold on
% plot(locs,Rpeaks/10,'v','markerfacecolor',[0 0.4470 0.7410],'MarkerEdgeColor',[0 0.4470 0.7410]);
% axis tight
% hold on
% % plot(time_mano, y/10, 'Color',[0.8500 0.3250 0.0980])
% plot(time_pie, z/10,'r')
% hold on
% plot(locs_ppg_pie,pks_ppg_pie/10,'v','MarkerEdgeColor',[1 0 0],'MarkerFaceColor',[1 0 0]);
% ylim([min((z/10)-0.05) max((v/10)+0.1)])
% % xlim([min(tm) max(tm)])
% legend('ECG','Picos R','PPG','Picos S')
% xlabel('Tiempo(segundos)')
% ylabel('Amplitud')
% %title('Mano');