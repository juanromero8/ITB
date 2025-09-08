clear all; close all; clc;
% cargas datos
delimiterIn = ',';
headerlinesIn = 0;
%Juan
% dat_mano = importdata('Juan\Derecho\Juan3_Mano_der_20230928-10_47_53_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Juan\Derecho\Juan3_Pie_der_20230928-10_47_53_AM.txt',delimiterIn,headerlinesIn);
%Jose 
dat_mano = importdata('Jose\Derecho\Jose2_Mano_der_20230928-11_31_53_AM.txt',delimiterIn,headerlinesIn);
dat_pie = importdata('Jose\Derecho\Jose2_Pie_der_20230928-11_31_53_AM.txt',delimiterIn,headerlinesIn);

% Filtro de datos
%Mano
time_mano = dat_mano(:,1);
ECG_mano = dat_mano(:,2);
PPG_mano = dat_mano(:,3);
F = 1/mean(diff(time_mano));
F = round(F);
LD = 17;
LI = 29;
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

x = smoothdata(filterECG_mano,'movmean','SmoothingFactor',0.25,'SamplePoints',time_mano);
y = smoothdata(filterPPG_mano,'lowess','SmoothingFactor',0.25,'SamplePoints',time_mano);
z = smoothdata(filterPPG_pie,'lowess','SmoothingFactor',0.25,'SamplePoints',time_pie);
der = diff(x);
% int = cumtrapz(x);
% int = int*(-1);

% Graficas
figure(6)
plot(time_mano,w);
hold on
plot(time_mano,y);
title('ECG y PPG Mano')

figure(7)
plot(time_mano,ECG_mano(F*LD:(F*LI)));
title('Raw ECG')

figure(8)
plot(time_mano,w);
hold on
plot(time_pie,z);
title('PPG Pie')
%%
figure(10)
plot(x)
hold on
plot(der)
hold on
plot(zeros(1,length(x)),'k')
xmax = max(x);
xpicos = zeros(length(x));
for i = 1:length(x)
    if (x(i)>xmax*0.5)
        xpicos(i)=x(i);
    end
end

figure(11)
plot(xpicos)
%%
ypicos = diff(xpicos);
hold on
plot(ypicos);
plot(zeros(1,length(x)),'k')

picos = [];
for j = 2:length(ypicos)
    if ypicos(j)<=0 && ypicos(j-1)>0
        picos = [picos j];
    end
end

figure(12) 
plot(der)
hold on
plot(picos,x(picos),'*r')
%%
smoothECG = sgolayfilt(der,7,21);
figure(13)
plot(smoothECG)
[oIdxQ, oIdxR, oIdxS] = detectWavePeaksQRS(der,time_mano(2:end));
[HR, tiempo, vectorT, tss] = computerHeratBeat(time_mano(2:end), oIdxR,F);
figure(14)
[pks_ecg,locs_ecg]=findpeaks(der,time_mano(2:end),'MinPeakDistance',tss-0.1);
findpeaks(der,time_mano(2:end),'MinPeakDistance',tss-0.1);
hold on
[pks_ppg,locs_ppg]=findpeaks(y,time_mano,'MinPeakDistance',tss-0.1);
findpeaks(y,time_mano,'MinPeakDistance',tss-0.1);
title('Mano');
%% Pie
figure(15)
[pks_ecg,locs_ecg]=findpeaks(der,time_mano(2:end),'MinPeakDistance',tss-0.1);
findpeaks(der,time_mano(2:end),'MinPeakDistance',tss-0.1);
hold on
[pks_ppg,locs_ppg_pie]=findpeaks(z,time_pie,'MinPeakDistance',tss-0.1);
findpeaks(z,time_pie,'MinPeakDistance',tss-0.1);
title('Pie');
%%
bd = 0.86; pd = 1.32; pie_dxo = 0.215;
pdpie = pd + pie_dxo;
bi = 0.795; pi = 1.305; pie_izq = 0.21;
pipie = pi + pie_izq;
%%
PTT_mano = (locs_ppg(1:end-1))-(locs_ecg(1:(end-1)));
PTT_pie = (locs_ppg_pie(2:end))-(locs_ecg(1:(end-1)));
VOP_mano_dxa = bd/mean(PTT_mano);
VOP_pie_dxo = pdpie/mean(PTT_pie);
VOP_mano_izq = bi/mean(PTT_mano);
VOP_pie_izq = pipie/mean(PTT_pie);
%ITB
ITB_dxo = VOP_pie_dxo/VOP_mano_dxa
ITB_izq = VOP_pie_izq/VOP_mano_izq



