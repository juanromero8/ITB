clear all; close all; clc;
% cargas datos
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
LD = 1;
LI = 50;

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
time_pie = time_pie(F*LD:(F*LI));
filterPPG_pie = (highpass(PPG_pie,0.45,Fpie)*(-1));
filterPPG_pie = filterPPG_pie(F*LD:(F*LI));

time_mano_inicio = time_mano(1);
time_mano = time_mano - time_mano_inicio;
time_pie_inicio = time_pie(1);
time_pie = time_pie - time_pie_inicio;

w = smoothdata(filterECG_mano,'movmean');
ecg = w/1000;

x = smoothdata(filterECG_mano,'movmean','SmoothingFactor',0.25,'SamplePoints',time_mano);
y = smoothdata(filterPPG_mano,'lowess','SmoothingFactor',0.25,'SamplePoints',time_mano);
z = smoothdata(filterPPG_pie,'lowess','SmoothingFactor',0.35,'SamplePoints',time_pie);
% z1 = smoothdata(filterPPG_pie,'lowess','SmoothingFactor',0.35,'SamplePoints',time_pie);
der = diff(x);
%%
w = w/1000; %Normaliza el valor de la amplitud en voltios (V)
tm = time_mano(2:end); %Vector de tiempo
wt = modwt(w,4,'sym4'); %4-level undecimatd DWT utilizando sym4 (Descomposición de la señal en los 4 coeficientes)
wtrec = zeros(size(wt));
wtrec(2:4,:) = wt(2:4,:); %Se obtiene el resultado de la descomposición correspondiente a los coeficientes d2 y d4
v = imodwt(wtrec,'sym4');%Se reconstruye la señal con lo correspondiente a los coeficientes d2 y d4
v = abs(v).^2; %Cuadrado de la magnitud de la señal
% v = abs(v);
filterder = lowpass(v,0.15, F);
avg = mean(v); %La media del cuadrado de la magnitud se usa como límite para la identificación de los picos de la señal
[Rpeaks,locs] = findpeaks(v(1:end-1),tm,'MinPeakHeight',4*avg,'MinPeakDistance',0.150); %3*avg  ----  0.150
% figure(1)
% plot(tm,v(1:end-1))
% hold on
% plot(locs,Rpeaks,'ro')

%HR
nohb = length(locs); %Número de pulsos
timelimit = length(der)/F;
HR = (nohb*60)/timelimit;

figure(1)
subplot(211)
plot(tm,w(1:end-1));
axis tight
xlabel('Segundos');
ylabel('Amplitud');
title('Señal ECG');

subplot(212)
plot(tm,v(1:end-1))
hold on
plot(locs,Rpeaks,'ro','markerfacecolor',[1 0 0]);
axis tight
xlabel('Segundos');
ylabel('Amplitud');
title('Reconstrucción wavelet - Picos R')
%%
tss = HR/60;
tss = 1 / tss;
tss = tss - (tss*0.15);
y = y/1000; %Normaliza el valor de la amplitud en voltios (V)
% y = y - min(y);
figure(2)
plot(tm,v(1:end-1))
% plot(time_mano,x/1000)
hold on
plot(locs,Rpeaks,'v','markerfacecolor',[1 0 0]);
axis tight
hold on
[pks_ppg,locs_ppg]=findpeaks(y,time_mano,'MinPeakDistance',tss-0.1);
%findpeaks(y,time_mano,'c-','MinPeakDistance',tss-0.1);
plot(time_mano, y, 'Color',[0.8500 0.3250 0.0980])
hold on
plot(locs_ppg,pks_ppg,'v','MarkerEdgeColor',[0.8500 0.3250 0.0980],'MarkerFaceColor',[0.8500 0.3250 0.0980]);
title('Mano');

z = z/100;
%z = z - min(z);
figure(3)
plot(tm,v(1:end-1))
hold on
plot(locs,Rpeaks,'v','markerfacecolor',[1 0 0]);
axis tight
hold on
[pks_ppg_pie,locs_ppg_pie]=findpeaks(z,time_pie,'MinPeakDistance',tss-0.1);
plot(time_pie, z, 'Color',[0.8500 0.3250 0.0980])
hold on
plot(locs_ppg_pie,pks_ppg_pie,'v','MarkerEdgeColor',[0.8500 0.3250 0.0980],'MarkerFaceColor',[0.8500 0.3250 0.0980]);
title('Pie');