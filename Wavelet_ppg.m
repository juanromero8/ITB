clear all; close all; clc;
% cargas datos
delimiterIn = ',';
headerlinesIn = 0;
% % 
% dat_mano = importdata('data2_Daniel_Junio 9.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('data1_Daniel_Junio 9.txt',delimiterIn,headerlinesIn);

% dat_mano = importdata('data2_Juan_Feb10.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('data1_Juan_Feb10.txt',delimiterIn,headerlinesIn);

% dat_mano = importdata('Romaldo2_Mano_Derecho_20230912-11_11_21_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Romaldo2_Pie_Derecho_20230912-11_11_21_AM.txt',delimiterIn,headerlinesIn);
% 
% dat_mano = importdata('Jose2_Mano_der_20230928-11_31_53_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Jose2_Pie_der_20230928-11_31_53_AM.txt',delimiterIn,headerlinesIn);

% dat_mano = importdata('Juan2_Mano_izq_20230928-10_52_35_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Juan2_Pie_izq_20230928-10_52_35_AM.txt',delimiterIn,headerlinesIn);


dat_mano = importdata('JF4_Mano_der_20230921-10_37_46_AM.txt',delimiterIn,headerlinesIn);
dat_pie = importdata('JF4_Pie_der_20230921-10_37_46_AM.txt',delimiterIn,headerlinesIn);
% % Filtro de datos
%Mano
time_mano = dat_mano(:,1);
ECG_mano = dat_mano(:,2);
PPG_mano = dat_mano(:,3);
F = 1/mean(diff(time_mano));
F = round(F);
% LD = 31;
% LI = 39;
LD = 1;
LI = 50;

time_mano = time_mano(F*LD:(F*LI));
filterECG_mano = highpass(ECG_mano,0.55,F);
filterECG_mano = filterECG_mano(F*LD:(F*LI));
filterPPG_mano = (highpass(PPG_mano,0.45,F)*(-1));
filterPPG_mano = filterPPG_mano(F*LD:(F*LI));
PPG_mano = (PPG_mano(F*LD:(F*LI))*(-1));

time_mano_inicio = time_mano(1);
time_mano = time_mano - time_mano_inicio;

%Pie
time_pie = dat_pie(:,1);
PPG_pie = dat_pie(:,2);
Fpie = 1/mean(diff(time_pie));
Fpie = round(Fpie);
time_pie = time_pie(F*LD:(F*LI));
filterPPG_pie = (highpass(PPG_pie,0.45,Fpie)*(-1));
filterPPG_pie = filterPPG_pie(F*LD:(F*LI));

time_pie_inicio = time_pie(1);
time_pie = time_pie - time_pie_inicio;

w = smoothdata(filterECG_mano,'movmean');
ecg = w/1000;

x = smoothdata(filterECG_mano,'movmean','SmoothingFactor',0.25,'SamplePoints',time_mano);
y = smoothdata(filterPPG_mano,'lowess','SmoothingFactor',0.25,'SamplePoints',time_mano);
%z = smoothdata(filterPPG_pie,'lowess','SmoothingFactor',0.35,'SamplePoints',time_pie);
z = smoothdata(filterPPG_pie,'movmean');
der = diff(x);
% der = sgolayfilt(der,7,21);
% Graficas
figure(1)
subplot(211)
plot(time_mano,filterPPG_mano);
axis tight
%hold on
% plot(time_mano,y);
title('PPG mano')
subplot(212)
% figure(2)
plot(time_pie,filterPPG_pie);
axis tight
title('PPG pie')




%%
%%
wname = 'sym4';
level = 5;
sorh = 's';
thr = 4.5;
[sigden_1,~,~,perf0,perfl2] = wdencmp('gbl',filterPPG_mano,wname,level,thr,sorh,1);
res = filterPPG_mano - sigden_1;
figure(2)
subplot(211)
plot(time_mano,filterPPG_mano,'r')
axis tight
hold on
plot(time_mano,sigden_1,'b')
axis tight
% hold on
% plot(PPG_pie(F*LD:(F*LI))*(-1),'k')
% axis tight
% legend('Raw','Wavelet')
% subplot(212)
% plot(res)
% axis tight
% title('Residuo')

%%
wname = 'sym4';
level = 5;
sorh = 's';
thr = 4.5;
[sigden_2,~,~,perf1,perfl3] = wdencmp('gbl',filterPPG_pie,wname,level,thr,sorh,1);
res1 = filterPPG_pie - sigden_2;
% figure(3)
subplot(212)
plot(time_pie,filterPPG_pie,'r')
axis tight
hold on
plot(time_pie,sigden_2,'b')
axis tight
% hold on
% plot(PPG_pie(F*LD:(F*LI))*(-1),'k')
% axis tight
legend('Raw','Wavelet')
% subplot(212)
% plot(res1)
% axis tight
% title('Residuo')

%%
figure(3)
subplot(211)
plot(time_pie,filterPPG_pie,'r')
axis tight
hold on
plot(time_pie,z,'b')
axis tight
subplot(212)
plot(time_pie,filterPPG_pie,'r')
axis tight
hold on
plot(time_pie,sigden_2,'b')
axis tight
%% PPG pie para paper
figure(4)
plot(time_pie,filterPPG_pie,'r')
axis tight
hold on
plot(time_pie,sigden_2,'b')
axis tight
% legend('Raw PPG','PPG processed')
% xlabel('Time(seconds)')
% ylabel('Amplitude')
% title('PPG')
legend('PPG sin filtrar','PPG filtrada')
xlabel('Tiempo (segundos)')
ylabel('Amplitud')
title('Señal de PPG')

