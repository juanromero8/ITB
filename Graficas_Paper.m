clear all; close all; clc;
% cargas datos
delimiterIn = ',';
headerlinesIn = 0;
% % De la tesis, la figura de PPG del filtro se hace con las señales
% data2_Daniel_Junio 9.txt entre el segundo 16 y 31
% La figura de ECG se hace con data2_Juan_Feb10 entre el segundo 16 y 31

dat_mano = importdata('data2_Daniel_Junio 9.txt',delimiterIn,headerlinesIn);
dat_pie = importdata('data1_Daniel_Junio 9.txt',delimiterIn,headerlinesIn);

% dat_mano = importdata('data2_Juan_Feb10.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('data1_Juan_Feb10.txt',delimiterIn,headerlinesIn);

% dat_mano = importdata('Romaldo2_Mano_Derecho_20230912-11_11_21_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Romaldo2_Pie_Derecho_20230912-11_11_21_AM.txt',delimiterIn,headerlinesIn);

% dat_mano = importdata('Jose2_Mano_der_20230928-11_31_53_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Jose2_Pie_der_20230928-11_31_53_AM.txt',delimiterIn,headerlinesIn);

% dat_mano = importdata('Juan2_Mano_izq_20230928-10_52_35_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Juan2_Pie_izq_20230928-10_52_35_AM.txt',delimiterIn,headerlinesIn);


% dat_mano = importdata('JF4_Mano_der_20230921-10_37_46_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('JF4_Pie_der_20230921-10_37_46_AM.txt',delimiterIn,headerlinesIn);
% % % Filtro de datos
%Mano
time_mano = dat_mano(:,1);
ECG_mano = dat_mano(:,2);
PPG_mano = dat_mano(:,3);
F = 1/mean(diff(time_mano));
F = round(F);
% LD = 30.6;
% LI = 33.7;
LD = 16;
% LI = time_mano(end);
LI = 31;

time_mano = time_mano(F*LD:(F*LI));
filterECG_mano = highpass(ECG_mano,0.55,F);
filterECG_mano = filterECG_mano(F*LD:(F*LI));
ECG_mano = (ECG_mano(F*LD:(F*LI)));
filterECG_mano = filterECG_mano/10000;
ECG_mano = ECG_mano/10000;
nuevo_ECG_mano = -0.004;
% ECG_antiguo = ECG_mano - ECG_mano(1) + nuevo_ECG_mano;


filterPPG_mano = (highpass(PPG_mano,0.45,F)*(-1));
filterPPG_mano = filterPPG_mano(F*LD:(F*LI));
PPG_mano = (PPG_mano(F*LD:(F*LI))*(-1));
filterPPG_mano = filterPPG_mano/10000;
PPG_mano = PPG_mano/10000;
nuevo_PPG_mano = 0;
PPG_antiguo = PPG_mano - PPG_mano(1) + nuevo_PPG_mano;

filterPPG_mano = filterPPG_mano - filterPPG_mano(1) + 0.005;

time_mano_inicio = time_mano(1);
time_mano = time_mano - time_mano_inicio;
% PPG_mano = PPG_mano + PPG_mano;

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
z = smoothdata(filterPPG_pie,'lowess','SmoothingFactor',0.25,'SamplePoints',time_pie);
der = diff(x);
% der = sgolayfilt(der,7,21);
% Graficas
% figure(1)
% subplot(211)
% plot(time_mano,filterPPG_mano);
% axis tight
% %hold on
% % plot(time_mano,y);
% title('PPG mano')
% subplot(212)
% % figure(2)
% plot(time_pie,filterPPG_pie);
% axis tight
% title('PPG pie')

% PPG_antiguo = PPG_antiguo - 0.2;

figure(1)
plot(time_mano,PPG_antiguo,'r');
axis tight
hold on
plot(time_mano,filterPPG_mano,'b');
% legend('Raw PPG', 'Filtered PPG')
% xlabel('Time(seconds)')
% ylabel('Amplitude')
legend('PPG sin filtrar', 'PPG filtrada')
xlabel('Tiempo (segundos)')
ylabel('Amplitud')
title('Señal de PPG')

figure(2)
plot(time_mano,ECG_mano,'r');
axis tight
hold on
plot(time_mano,filterECG_mano,'b');
% legend('Raw ECG', 'Filtered ECG')
% xlabel('Time(seconds)')
% ylabel('Amplitude')
legend('ECG sin filtrar', 'ECG filtrada')
xlabel('Tiempo (segundos)')
ylabel('Amplitud')
title('Señal de ECG')

figure(3)
subplot(211)
plot(time_mano,ECG_mano,'r');
axis tight
hold on
plot(time_mano,filterECG_mano,'b');
legend('Raw ECG', 'Filtered ECG')
xlabel('Time(seconds)')
ylabel('Amplitude')
title('ECG')

subplot(212)
plot(time_mano,PPG_antiguo,'r');
axis tight
hold on
plot(time_mano,filterPPG_mano,'b');
legend('Raw PPG', 'Filtered PPG')
xlabel('Time(seconds)')
ylabel('Amplitude')
title('PPG')



% 
% figure(3)
% plot(time_mano,filterECG_mano,'b');
% axis tight
% xlabel('Time(seconds)')
% ylabel('Amplitude')
% title('ECG')
% 
% figure(4)
% plot(time_mano,y,'b');
% axis tight
% xlabel('Time(seconds)')
% ylabel('Amplitude')
% title('PPG')