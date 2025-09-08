clear all; close all; clc;
% cargas datos
delimiterIn = ',';
headerlinesIn = 0;

% dat_mano = importdata('data2_Juan_Feb10.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('data1_Juan_Feb10.txt',delimiterIn,headerlinesIn);

%Jose 
dat_mano = importdata('Jose2_Mano_der_20230928-11_31_53_AM.txt',delimiterIn,headerlinesIn);
dat_pie = importdata('Jose2_Pie_der_20230928-11_31_53_AM.txt',delimiterIn,headerlinesIn);

%Juan
% dat_mano = importdata('Juan3_Mano_der_20230928-10_47_53_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Juan3_Pie_der_20230928-10_47_53_AM.txt',delimiterIn,headerlinesIn);


% Filtro de datos
%Mano
time_mano = dat_mano(:,1);
ECG_mano = dat_mano(:,2);
PPG_mano = dat_mano(:,3);
F = 1/mean(diff(time_mano));
F = round(F);
LD = 20;
LI = 40;
time_mano = time_mano(F*LD:(F*LI));
filterECG_mano = highpass(ECG_mano,0.55,F);
filterECG_mano = filterECG_mano(F*LD:(F*LI));
filterPPG_mano = (highpass(PPG_mano,0.45,F)*(-1));
filterPPG_mano = filterPPG_mano(F*LD:(F*LI));

x = smoothdata(filterECG_mano,'movmean','SmoothingFactor',0.25,'SamplePoints',time_mano);
y = smoothdata(filterPPG_mano,'lowess','SmoothingFactor',0.25,'SamplePoints',time_mano);
der = (diff(x)/1000);
der = sgolayfilt(der,7,21);

% Graficas
figure(1)
plot(time_mano,x/1000);
axis tight
% hold on
% plot(time_mano,y);
title('ECG')

figure(2)
plot(time_mano(2:end),der);
axis tight
title('ECG derivada')

%% 
der2 = der.^2;
figure(3)
plot(time_mano(2:end),der2);
axis tight
title('ECG derivada ^2')

filterder2 = lowpass(der2,0.15,F);

figure(4)
plot(time_mano(2:end),filterder2);
axis tight
title('ECG - Onda R')
