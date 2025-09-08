clear all; close all; clc;
% cargas datos
delimiterIn = ',';
headerlinesIn = 0;

% dat_mano = importdata('data2_Juan_Feb10.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('data1_Juan_Feb10.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Eduardo\Derecho\Edu2_Mano_derecho_20230919-11_59_13_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Eduardo\Derecho\Edu2_Pie_derecho_20230919-11_59_13_AM.txt',delimiterIn,headerlinesIn);

% JuanFrancisco
% dat_mano = importdata('JuanFrancisco\Derecho\JF4_Mano_der_20230921-10_37_46_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('JuanFrancisco\Derecho\JF4_Pie_der_20230921-10_37_46_AM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('JuanFrancisco\Derecho\Ledba2_Mano_derecho_20230919-10_17_03_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('JuanFrancisco\Derecho\Ledba2_Pie_derecho_20230919-10_17_03_AM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('JuanFrancisco\Izquierdo\JF_Mano_izquierdo_20230921-10_40_21_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('JuanFrancisco\Izquierdo\JF_Pie_izquierdo_20230921-10_40_21_AM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('JuanFrancisco\Izquierdo\JF2_Mano_izquierdo_20230921-10_42_22_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('JuanFrancisco\Izquierdo\JF2_Pie_izquierdo_20230921-10_42_22_AM.txt',delimiterIn,headerlinesIn);

%Lidia
% dat_mano = importdata('Lidia\Derecho\Lidia_Mano_derecho_20230921-01_25_55_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Lidia\Derecho\Lidia_Pie_derecho_20230921-01_25_55_PM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Lidia\Derecho\Lidia2_Mano_der_20230921-01_28_20_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Lidia\Derecho\Lidia2_Pie_der_20230921-01_28_20_PM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Lidia\Izquierdo\Lidia2_Mano_izq_20230921-01_22_53_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Lidia\Izquierdo\Lidia2_Pie_izq_20230921-01_22_53_PM.txt',delimiterIn,headerlinesIn);

%Monica
% dat_mano = importdata('Monica\Derecho\Monica2_Mano_derecho_20230921-12_00_33_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Monica\Derecho\Monica2_Pie_derecho_20230921-12_00_33_PM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Monica\Derecho\Monica3_Mano_derecho_20230921-12_02_01_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Monica\Derecho\Monica3_Pie_derecho_20230921-12_02_01_PM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Monica\Izquierdo\Monica_Mano_izquierdo_20230921-11_55_03_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Monica\Izquierdo\Monica_Pie_izquierdo_20230921-11_55_03_AM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Monica\Izquierdo\Monica2_Mano_izquierdo_20230921-11_57_02_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Monica\Izquierdo\Monica2_Pie_izquierdo_20230921-11_57_02_AM.txt',delimiterIn,headerlinesIn);

%Roberto
% dat_mano = importdata('Roberto\Derecho\Roberto_Mano_derecho_20230921-02_09_26_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Roberto\Derecho\Roberto_Pie_derecho_20230921-02_09_26_PM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Roberto\Derecho\Roberto3_Mano_derecho_20230921-02_13_44_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Roberto\Derecho\Roberto3_Pie_derecho_20230921-02_13_44_PM.txt',delimiterIn,headerlinesIn);
dat_mano = importdata('Roberto\Izquierdo\Roberto2_Mano_izq_20230921-02_06_20_PM.txt',delimiterIn,headerlinesIn);
dat_pie = importdata('Roberto\Izquierdo\Roberto2_Pie_izq_20230921-02_06_20_PM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Roberto\Izquierdo\Silvia2_Mano_izquierdo_20230919-12_50_15_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Roberto\Izquierdo\Silvia2_Pie_izquierdo_20230919-12_50_15_PM.txt',delimiterIn,headerlinesIn);

% Filtro de datos
%Mano
time_mano = dat_mano(:,1);
ECG_mano = dat_mano(:,2);
PPG_mano = dat_mano(:,3);
F = 1/mean(diff(time_mano));
F = round(F);
LD = 2;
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

x = smoothdata(filterECG_mano,'movmean','SmoothingFactor',0.25,'SamplePoints',time_mano);
y = smoothdata(filterPPG_mano,'lowess','SmoothingFactor',0.25,'SamplePoints',time_mano);
z = smoothdata(filterPPG_pie,'lowess','SmoothingFactor',0.25,'SamplePoints',time_pie);
der = diff(x);
der = sgolayfilt(der,7,21);
% Graficas
figure(1)
subplot(211)
plot(time_mano,w);
axis tight
%hold on
% plot(time_mano,y);
title('ECG')
subplot(212)
% figure(2)
plot(time_mano(2:end),der);
axis tight
title('ECG derivada')
% plot(time_mano,ECG_mano(F*LD:(F*LI)));
% title('Raw ECG')

% figure(3)
% plot(time_mano,w);
% hold on
% plot(time_pie,z);
% title('PPG Pie')

%% 
% qrsEx = der(41.9*F:42.9*F)/1000;
% fb = dwtfilterbank('Wavelet','sym4','SignalLength',numel(qrsEx),'Level',3);
% psi = wavelets(fb);
% figure(3)
% plot(qrsEx)
% hold on
% plot(-2*circshift(psi(3,:),[0 -8]),'r')
% axis tight
% hold off
%%
w = w/1000; %Normaliza el valor de la amplitud en voltios (V)
tm = time_mano(2:end); %Vector de tiempo
wt = modwt(w,4,'sym4'); %4-level undecimatd DWT utilizando sym4 (Descomposición de la señal en los 4 coeficientes)
wtrec = zeros(size(wt));
wtrec(3:4,:) = wt(3:4,:); %Se obtiene el resultado de la descomposición correspondiente a los coeficientes d3 y d4
v = imodwt(wtrec,'sym4');%Se reconstruye la señal con lo correspondiente a los coeficientes d3 y d4
v = abs(v).^2; %Cuadrado de la magnitud de la señal
filterder = lowpass(v,0.15, F);
avg = mean(v); %La media del cuadrado de la magnitud se usa como límite para la identificación de los picos de la señal
[Rpeaks,locs] = findpeaks(v(1:end-1),tm,'MinPeakHeight',3*avg,'MinPeakDistance',0.150); %3*avg  ----  0.150
figure(3)
plot(tm,v(1:end-1))
hold on
plot(locs,Rpeaks,'ro')

% figure(7)
% plot(tm,v(1:end-1),'r')

%HR
nohb = length(locs); %Número de pulsos
timelimit = length(der)/F;
HR = (nohb*60)/timelimit;

figure(4)
subplot(211)
plot(tm,w(1:end-1));
axis tight
xlabel('Segundos');
title('Señal ECG');

subplot(212)
plot(tm,v(1:end-1))
hold on
plot(locs,Rpeaks,'ro');
axis tight
xlabel('Segundos');
title('Picos R señal ECG');

% https://www.youtube.com/watch?v=6VFm5Ov5rJU&ab_channel=ExploringTechnologies

%%
der = der/1000; %Normaliza el valor de la amplitud en voltios (V)
tm = time_mano(2:end); %Vector de tiempo
wt = modwt(der,4,'sym4'); %4-level undecimatd DWT utilizando sym4 (Descomposición de la señal en los 4 coeficientes)
wtrec = zeros(size(wt));
wtrec(3:4,:) = wt(3:4,:); %Se obtiene el resultado de la descomposición correspondiente a los coeficientes d3 y d4
v = imodwt(wtrec,'sym4');%Se reconstruye la señal con lo correspondiente a los coeficientes d3 y d4
v = abs(v).^2; %Cuadrado de la magnitud de la señal
filterder = lowpass(v,0.15, F);
avg = mean(v); %La media del cuadrado de la magnitud se usa como límite para la identificación de los picos de la señal
[Rpeaks,locs] = findpeaks(v,tm,'MinPeakHeight',3*avg,'MinPeakDistance',0.150); %3*avg  ----  0.150
% figure(5)
% plot(tm,v)
% hold on
% plot(locs,Rpeaks,'ro')

%HR
nohb = length(locs); %Número de pulsos
timelimit = length(der)/F;
HR = (nohb*60)/timelimit;

figure(6)
subplot(211)
plot(tm,der);
axis tight
xlabel('Segundos');
title('Señal ECG derivada');

subplot(212)
plot(tm,v)
hold on
plot(locs,Rpeaks,'ro');
axis tight
xlabel('Segundos');
title('Picos R señal ECG');
