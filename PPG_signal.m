clear all; close all; clc;
% cargas datos
delimiterIn = ',';
headerlinesIn = 0;

dat_mano = importdata('JF4_Mano_der_20230921-10_37_46_AM.txt',delimiterIn,headerlinesIn);
dat_pie = importdata('JF4_Pie_der_20230921-10_37_46_AM.txt',delimiterIn,headerlinesIn);

% dat_mano = importdata('JM_Mano_derecho_20230919-01_44_58_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('JM_Pie_derecho_20230919-01_44_58_PM.txt',delimiterIn,headerlinesIn);

% dat_mano = importdata('Romaldo2_Mano_Derecho_20230912-11_11_21_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Romaldo2_Pie_Derecho_20230912-11_11_21_AM.txt',delimiterIn,headerlinesIn);

time_mano = dat_mano(:,1);
ECG_mano = dat_mano(:,2);
PPG_mano = dat_mano(:,3);
F = 1/mean(diff(time_mano));
F = round(F);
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
time_pie = time_pie(F*LD:(F*LI));
filterPPG_pie = (highpass(PPG_pie,0.45,Fpie)*(-1));
filterPPG_pie = filterPPG_pie(F*LD:(F*LI));

w = smoothdata(filterECG_mano,'movmean');
ecg = w/1000;

x = smoothdata(filterECG_mano,'movmean','SmoothingFactor',0.25,'SamplePoints',time_mano);
y = smoothdata(filterPPG_mano,'lowess','SmoothingFactor',0.25,'SamplePoints',time_mano);
z = smoothdata(filterPPG_pie,'lowess','SmoothingFactor',0.35,'SamplePoints',time_pie);
z1 = smoothdata(filterPPG_pie,'lowess','SmoothingFactor',0.5,'SamplePoints',time_pie);
der = diff(x);

% Graficas
figure(1)
% plot(time_mano,w);
% hold on
plot(time_mano,y);
title('PPG Mano')
%% 
figure(2)
plot(time_pie,z,'b');
hold on
plot(time_pie,z1,'r');
hold on
plot(time_pie,filterPPG_pie,'MarkerEdgeColor',[0.8500 0.3250 0.0980]);
title('PPG Pie')