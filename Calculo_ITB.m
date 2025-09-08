clear all; close all; clc;
% cargas datos
delimiterIn = ',';
headerlinesIn = 0;

dat_mano = importdata('data2_Daniel_Junio 9.txt',delimiterIn,headerlinesIn);
dat_pie = importdata('data1_Daniel_Junio 9.txt',delimiterIn,headerlinesIn);

% Josefa
% dat_mano = importdata('12_09_2023\Josefa\Derecho\Josefa_Mano_Derecho_20230912-10_22_09_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('12_09_2023\Josefa\Derecho\Josefa_Pie_Derecho_20230912-10_22_09_AM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('12_09_2023\Josefa\Derecho\Josefa2_Mano_Derecho_20230912-10_25_12_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('12_09_2023\Josefa\Derecho\Josefa2_Pie_Derecho_20230912-10_25_12_AM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('12_09_2023\Josefa\Izquierdo\Josefa5_Mano_izq_20230912-10_33_52_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('12_09_2023\Josefa\Izquierdo\Josefa5_Pie_izq_20230912-10_33_52_AM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('12_09_2023\Josefa\Izquierdo\Josefa4_Mano_izq_20230912-10_30_32_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('12_09_2023\Josefa\Izquierdo\Josefa4_Pie_izq_20230912-10_30_32_AM.txt',delimiterIn,headerlinesIn);
%Gerardo
% dat_mano = importdata('12_09_2023\Gerardo\Derecho\Gerardo2_Mano_derecho_20230912-01_31_00_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('12_09_2023\Gerardo\Derecho\Gerardo2_Pie_derecho_20230912-01_31_00_PM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('12_09_2023\Gerardo\Izquierdo\Gerardo_Mano_izq_20230912-01_34_56_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('12_09_2023\Gerardo\Izquierdo\Gerardo_Pie_izq_20230912-01_34_56_PM.txt',delimiterIn,headerlinesIn);
%Antonio
% dat_mano = importdata('12_09_2023\Antonio\Derecho\Antonio2_Mano_derecho_20230912-12_51_44_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('12_09_2023\Antonio\Derecho\Antonio2_Pie_derecho_20230912-12_51_44_PM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('12_09_2023\Antonio\Izquierdo\Antonio4_Mano_izq_20230912-12_58_20_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('12_09_2023\Antonio\Izquierdo\Antonio4_Pie_izq_20230912-12_58_20_PM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('12_09_2023\Antonio\Izquierdo\Antonio5_Mano_izq_20230912-01_01_22_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('12_09_2023\Antonio\Izquierdo\Antonio5_Pie_izq_20230912-01_01_22_PM.txt',delimiterIn,headerlinesIn);
%Chen
% dat_mano = importdata('12_09_2023\Chen\Derecho\Chen2_Mano_derecho_20230912-12_03_07_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('12_09_2023\Chen\Derecho\Chen2_Pie_derecho_20230912-12_03_07_PM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('12_09_2023\Chen\Izquierdo\Chen_Mano_izquierdo_20230912-12_06_00_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('12_09_2023\Chen\Izquierdo\Chen_Pie_izquierdo_20230912-12_06_00_PM.txt',delimiterIn,headerlinesIn);
%Romaldo
% dat_mano = importdata('12_09_2023\Romaldo\Derecho\Romaldo2_Mano_Derecho_20230912-11_11_21_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('12_09_2023\Romaldo\Derecho\Romaldo2_Pie_Derecho_20230912-11_11_21_AM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('12_09_2023\Romaldo\Izquierdo\Romaldo2_Mano_izq_20230912-11_16_53_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('12_09_2023\Romaldo\Izquierdo\Romaldo2_Pie_izq_20230912-11_16_53_AM.txt',delimiterIn,headerlinesIn);

%Jesus
% dat_mano = importdata('Je_Mano_der_20230927-10_36_24_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Je_Pie_der_20230927-10_36_24_AM.txt',delimiterIn,headerlinesIn);

% Filtro de datos
%Mano
time_mano = dat_mano(:,1);
ECG_mano = dat_mano(:,2);
PPG_mano = dat_mano(:,3);
F = 1/mean(diff(time_mano));
F = round(F);
LD = 20;
LI = 30;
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
time_pie = time_pie(Fpie*LD:(Fpie *LI));
filterPPG_pie = (highpass(PPG_pie,0.45,Fpie)*(-1));
filterPPG_pie = filterPPG_pie(Fpie *LD:(Fpie *LI));


w = smoothdata(filterECG_mano,'movmean');

x = smoothdata(filterECG_mano,'movmean','SmoothingFactor',0.25,'SamplePoints',time_mano);
y = smoothdata(filterPPG_mano,'lowess','SmoothingFactor',0.25,'SamplePoints',time_mano);
z = smoothdata(filterPPG_pie,'lowess','SmoothingFactor',0.35,'SamplePoints',time_pie);
der = diff(x);
% Graficas
figure(5)
plot(time_mano,w);
hold on
plot(time_mano,y);
title('ECG y PPG Mano')

figure(2)
plot(time_mano,w);
hold on
plot(time_pie,z);
title('PPG Pie')
% HR y tiempo de muestreo (tss)
%[oIdxQ, oIdxR, oIdxS] = detectWavePeaksQRS(filterECG_mano,time_mano);
%%
[oIdxQ, oIdxR, oIdxS] = detectWavePeaksQRS(x,time_mano);
[HR, tiempo, vectorT, tss] = computerHeratBeat(time_mano, oIdxR,F);
% Picos mano
figure(5)
[pks_ecg,locs_ecg]=findpeaks(x,time_mano(1:end),'MinPeakDistance',tss-0.1);
findpeaks(x,time_mano(1:end),'MinPeakDistance',tss-0.1);
hold on
[pks_ppg,locs_ppg]=findpeaks(y,time_mano,'MinPeakDistance',tss-0.1);
findpeaks(y,time_mano,'MinPeakDistance',tss-0.1);
title('Mano');
% Picos pie
figure(4)
[pks_ecg,locs_ecg]=findpeaks(x,time_mano(1:end),'MinPeakDistance',tss-0.1);
findpeaks(x,time_mano(1:end),'MinPeakDistance',tss-0.1);
hold on
[pks_ppg,locs_ppg_pie]=findpeaks(z,time_pie,'MinPeakDistance',tss-0.1);
findpeaks(z,time_pie,'MinPeakDistance',tss-0.1);
title('Pie');
%
% Longitud de las arterias
%Alt = 163;
%Lado derecho
bd = 85; pd = 118; pie_dxo = 18.5;
% bd = ((1.07874015748032*Alt) +(-92.8858267716535))/100;
% pd = ((0.001445*Alt^3)+(-0.7949*Alt^2)+(146.3*Alt)+(-8849))/100;
% pie = ((-0.0000723*Alt^3)+(0.0255*Alt^2)+(-2.0553*Alt)+(-10.4738))/100;
% pdpie = pd + pie;
%bd = ((0.5020*Alt) + 4.0650)/100;
%pd = (1.0e+03 * ((0.000000295981501*Alt^3) + (-0.000143553975761*Alt^2) + (0.023682633531528*Alt) + (-1.205723287846098)))/100;
% pie_dxo = ((0.094224148922606*Alt) + 4.628394746908063)/100;
pdpie = pd + pie_dxo;
%Lado izquierdo
bi = 75; pi = 117; pie_izq = 17.5;
% bi = ((0.702755905511811*Alt) + (-38.8018372703411))/100;
% pi = ((0.0121516062043507*Alt^3)+(-6.34068220945099*Alt^2)+(1102.75973317843*Alt)+(-63800.3151100434))/100; 
% pipie = pi + pie;
% bi = ((0.4417*Alt) + 8.5782)/100;
% pi = (1.0e+03 * ((0.000001584338902*Alt^3) + (-0.000791348111211*Alt^2) + (0.131817274842712*Alt) + (-7.200546489474088)))/100;
% pie_izq = ((0.101810531684305*Alt) + 3.182710697437190)/100;
pipie = pi + pie_izq;
%% VOP
PTT_mano = (locs_ppg(1:end))-(locs_ecg(1:(end-1)));
PTT_pie = (locs_ppg_pie(2:end))-(locs_ecg(1:(end-1)));
VOP_mano_dxa = bd/mean(PTT_mano);
VOP_pie_dxo = pdpie/mean(PTT_pie);
VOP_mano_izq = bi/mean(PTT_mano);
VOP_pie_izq = pipie/mean(PTT_pie);
%ITB
ITB_dxo = VOP_pie_dxo/VOP_mano_dxa
ITB_izq = VOP_pie_izq/VOP_mano_izq

%% Velocidad de la onda de pulso
%PTT Mano
if length(locs_ppg)==length(locs_ecg)%Vectores de igual tamaño
    PTT_mano = (locs_ppg(1:end)-locs_ecg(1:end));
    PTT_mano = sort(PTT_mano);
    PTT_mano = PTT_mano(3:end-3);
    if PTT_mano < 0 %PPG inicia antes que el ECG, se organiza quitando el primer datos de ppg y el ultimo de ecg
        locs_ppg = locs_ppg(2:end);
        locs_ecg = locs_ecg(1:end-1);
        PTT_mano = (locs_ppg(1:end)-locs_ecg(1:end));
        PTT_mano = sort(PTT_mano);
        PTT_mano = PTT_mano(3:end-3);
    end
else
    if length(locs_ppg) > length(locs_ecg) %Vectores de tamaños diferentes
        if locs_ppg(1) < locs_ecg(1) %El valor de ecg es mayor que el de ppg, por tanto se quita el primer dato de ppg para que empiece el ecg
            locs_ppg = locs_ppg(2:end);
            locs_ecg = locs_ecg(1:end);
            PTT_mano = (locs_ppg(1:end)-locs_ecg(1:end));
            PTT_mano = sort(PTT_mano);
            PTT_mano = PTT_mano(3:end-3);
        else 
            locs_ppg = 0;
            locs_ecg = 0;
        end
    elseif length(locs_ppg) < length(locs_ecg) %Vectores de tamaño diferente, el vector de ecg es mas grande que el de ppg, se quita el ultimo dato de ecg
        if locs_ppg(end) < locs_ecg(end)
            locs_ppg = locs_ppg(1:end);
            locs_ecg = locs_ecg(1:end-1);
            PTT_mano = (locs_ppg(1:end)-locs_ecg(1:end));
            PTT_mano = sort(PTT_mano);
            PTT_mano = PTT_mano(3:end-3);
        else
            locs_ppg = 0;
            locs_ecg = 0;
        end   
    end
end
%%
%PTT_pie
if length(locs_ppg_pie)==length(locs_ecg)%Vectores de igual tamaño
    PTT_pie = (locs_ppg_pie(1:end)-locs_ecg(1:end));
    PTT_pie = sort(PTT_pie);
    PTT_pie = PTT_pie(3:end-3);
    if PTT_pie < 0 %PPG inicia antes que el ECG, se organiza quitando el primer datos de ppg y el ultimo de ecg
        locs_ppg_pie = locs_ppg_pie(2:end);
        locs_ecg = locs_ecg(1:end-1);
        PTT_pie = (locs_ppg_pie(1:end)-locs_ecg(1:end));
        PTT_pie = sort(PTT_pie);
        PTT_pie = PTT_pie(3:end-3);
    end
else
    if length(locs_ppg_pie) > length(locs_ecg) %Vectores de tamaños diferentes
        if locs_ppg_pie(1) < locs_ecg(1) %El valor de ecg es mayor que el de ppg, por tanto se quita el primer dato de ppg para que empiece el ecg
            locs_ppg_pie = locs_ppg_pie(2:end);
            locs_ecg = locs_ecg(1:end);
            PTT_pie = (locs_ppg_pie(1:end)-locs_ecg(1:end));
            PTT_pie = sort(PTT_pie);
            PTT_pie = PTT_pie(3:end-3);
        else 
            locs_ppg_pie = 0;
            locs_ecg = 0;
        end
    elseif length(locs_ppg_pie) < length(locs_ecg) %Vectores de tamaño diferente, el vector de ecg es mas grande que el de ppg, se quita el ultimo dato de ecg
            
        %if locs_ppg_pie(end) < locs_ecg(end)
            locs_ppg_pie = locs_ppg_pie(1:end);
            locs_ecg = locs_ecg(1:end-1);
            PTT_pie = (locs_ppg_pie(1:end)-locs_ecg(1:end));
            PTT_pie = sort(PTT_pie);
            PTT_pie = PTT_pie(3:end-3);
%         else
%             locs_ppg_pie = 0;
%             locs_ecg = 0;
         %end   
    end
end

% PTT_mano = (locs_ppg(3:(end-1)))-(locs_ecg(3:(end-1)));
% PTT_pie = (locs_ppg_pie(3:end))-(locs_ecg(3:(end-1)));







