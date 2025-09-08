clear all; close all; clc;
% cargas datos
delimiterIn = ',';
headerlinesIn = 0;
% % 
% dat_mano = importdata('Romaldo2_Mano_Derecho_20230912-11_11_21_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Romaldo2_Pie_Derecho_20230912-11_11_21_AM.txt',delimiterIn,headerlinesIn);

% dat_mano = importdata('Jose2_Mano_der_20230928-11_31_53_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Jose2_Pie_der_20230928-11_31_53_AM.txt',delimiterIn,headerlinesIn);

dat_mano = importdata('Juan2_Mano_izq_20230928-10_52_35_AM.txt',delimiterIn,headerlinesIn); %Figura 4b paper 40 -47 segundos
dat_pie = importdata('Juan2_Pie_izq_20230928-10_52_35_AM.txt',delimiterIn,headerlinesIn);

 
% dat_mano = importdata('JF4_Mano_der_20230921-10_37_46_AM.txt',delimiterIn,headerlinesIn); %Figura 4a paper 25 -32 segundos
% dat_pie = importdata('JF4_Pie_der_20230921-10_37_46_AM.txt',delimiterIn,headerlinesIn);

%  Filtro de datos
%Mano
time_mano = dat_mano(:,1);
ECG_mano = dat_mano(:,2);
PPG_mano = dat_mano(:,3);
F = 1/mean(diff(time_mano));
F = round(F);
% LD = 30.6;
% LI = 33.7;
LD = 40;
LI = 47;

time_mano = time_mano(F*LD:(F*LI));
filterECG_mano = highpass(ECG_mano,0.55,F);
filterECG_mano = filterECG_mano(F*LD:(F*LI));
% filterECG_mano = filterECG_mano/10000;
filterPPG_mano = (highpass(PPG_mano,0.45,F)*(-1));
filterPPG_mano = filterPPG_mano(F*LD:(F*LI));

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

w = smoothdata(filterECG_mano,'movmean');
ecg = w/1000;

x = smoothdata(filterECG_mano,'movmean','SmoothingFactor',0.25,'SamplePoints',time_mano);
y = smoothdata(filterPPG_mano,'lowess','SmoothingFactor',0.25,'SamplePoints',time_mano);
z = smoothdata(filterPPG_pie,'lowess','SmoothingFactor',0.25,'SamplePoints',time_pie);
der = diff(x);
% der = sgolayfilt(der,7,21);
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

%% Descomposición de la señal en los coeficientes de detalle
w = w/1000; %Normaliza el valor de la amplitud en voltios (V)
tm = time_mano(2:end); %Vector de tiempo

%Coeficientes de la descomposición Wavelet
[c,l] = wavedec(w,4,'sym4');

%Coeficientes de aproximación (Frecuencias bajas) (Extrae la salida del
%último filtro paso bajo)
approx = appcoef(c,l,'sym4');

%Coeficientes de detalle (Frecuencias altas) (Extrae las salidas de los
%filtros paso alto)
[cd1, cd2, cd3, cd4] = detcoef(c,l,[1,2,3,4]);

% figure(2)
% subplot(6,1,1)
% plot(w)
% title('Señal original')
% subplot(6,1,2)
% plot(approx)
% title('Coeficientes de aproximación')
% subplot(6,1,3)
% plot(cd4)
% title('Coeficientes de detalle - Nivel 4')
% subplot(6,1,4)
% plot(cd3)
% title('Coeficientes de detalle - Nivel 3')
% subplot(6,1,5)
% plot(cd2)
% title('Coeficientes de detalle - Nivel 2')
% subplot(6,1,6)
% plot(cd1)
% title('Coeficientes de detalle - Nivel 1')

figure(2)
subplot(5,1,1)
plot(w)
xlim([0 length(w)]);
title('Señal original')
xlabel('Muestras');
ylabel('Amplitud');
subplot(5,1,2)
plot(cd4)
xlim([0 length(cd4)]);
title('Coeficientes de detalle - Nivel 4')
xlabel('Muestras');
ylabel('Amplitud');
subplot(5,1,3)
plot(cd3)
xlim([0 length(cd3)]);
title('Coeficientes de detalle - Nivel 3')
xlabel('Muestras');
ylabel('Amplitud');
subplot(5,1,4)
plot(cd2)
xlim([0 length(cd2)]);
title('Coeficientes de detalle - Nivel 2')
xlabel('Muestras');
ylabel('Amplitud');
subplot(5,1,5)
plot(cd1)
xlim([0 length(cd1)]);
title('Coeficientes de detalle - Nivel 1')
xlabel('Muestras');
ylabel('Amplitud');
 
%%
%w = w/1000; %Normaliza el valor de la amplitud en voltios (V)
%tm = time_mano(2:end); %Vector de tiempo
wt = modwt(w,4,'sym4'); %4-level undecimatd DWT utilizando sym4 (Descomposición de la señal en los 4 coeficientes)
wtrec = zeros(size(wt));
wtrec(3:4,:) = wt(3:4,:); %Se obtiene el resultado de la descomposición correspondiente a los coeficientes d3 y d4
% wtrec(2:4,:) = wt(2:4,:); %Se obtiene el resultado de la descomposición correspondiente a los coeficientes d3 y d4
v = imodwt(wtrec,'sym4');%Se reconstruye la señal con lo correspondiente a los coeficientes d3 y d4
v = abs(v).^2; %Cuadrado de la magnitud de la señal
% v = abs(v);
filterder = lowpass(v,0.15, F);
avg = mean(v); %La media del cuadrado de la magnitud se usa como límite para la identificación de los picos de la señal
[Rpeaks,locs] = findpeaks(v(1:end-1),tm,'MinPeakHeight',4*avg,'MinPeakDistance',0.150); %3*avg  ----  0.150
figure(3)
plot(tm,v(1:end-1))
hold on
plot(locs,Rpeaks,'ro')

%HR
nohb = length(locs); %Número de pulsos
timelimit = length(der)/F;
HR = (nohb*60)/timelimit;

figure(4)
subplot(211)
plot(tm,w(1:end-1));
axis tight
% xlabel('Time (seconds)');
% ylabel('Amplitude');
% title('ECG');
xlabel('Tiempo (segundos)');
ylabel('Amplitud');
title('Señal ECG');

subplot(212)
plot(tm,v(1:end-1))
hold on
plot(locs,Rpeaks,'ro','markerfacecolor',[1 0 0]);
axis tight
% xlabel('Time (seconds)');
% ylabel('Amplitude');
% title('Wavelet Reconstruction')
xlabel('Tiempo (segundos)');
ylabel('Amplitud');
title('Reconstrucción Wavelet')

%%
%w = w.^2;
% ecg = abs(ecg.^2);
figure(5)
plot(tm, abs(ecg(1:end-1)), 'b');
hold on
% plot(tm, abs(w(1:end-1)), 'b');
% hold on
plot(tm, v(1:end-1),'r')
hold on
plot(locs,Rpeaks,'ro','markerfacecolor',[1 0 0]);
legend('ECG','Wavelet Reconstruction');
xlabel('Time (seconds)');
ylabel('Amplitude');
title('ECG original vs Reconstrucción Wavelet')


