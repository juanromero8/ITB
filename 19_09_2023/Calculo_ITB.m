clear all; close all; clc;
% cargas datos
delimiterIn = ',';
headerlinesIn = 0;
% Lebda
% dat_mano = importdata('Lebda\Derecho\Ledba_Mano_derecho_20230919-10_14_48_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Lebda\Derecho\Ledba_Pie_derecho_20230919-10_14_48_AM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Lebda\Derecho\Ledba2_Mano_derecho_20230919-10_17_03_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Lebda\Derecho\Ledba2_Pie_derecho_20230919-10_17_03_AM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Lebda\Izquierdo\Ledba_Mano_izquierdo_20230919-10_22_05_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Lebda\Izquierdo\Ledba_Pie_izquierdo_20230919-10_22_05_AM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Lebda\Izquierdo\Ledba3_Mano_izquierdo_20230919-10_24_13_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Lebda\Izquierdo\Ledba3_Pie_izquierdo_20230919-10_24_13_AM.txt',delimiterIn,headerlinesIn);

%Sihen
% dat_mano = importdata('Sihen\Derecho\Sihen_Mano_derecho_20230919-10_58_56_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Sihen\Derecho\Sihen_Pie_derecho_20230919-10_58_56_AM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Sihen\Izquierdo\Sihen4_Mano_izquierdo_20230919-11_05_54_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Sihen\Izquierdo\Sihen4_Pie_izquierdo_20230919-11_05_54_AM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Sihen\Izquierdo\Sihen5_Mano_izquierdo_20230919-11_07_27_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Sihen\Izquierdo\Sihen5_Pie_izquierdo_20230919-11_07_27_AM.txt',delimiterIn,headerlinesIn);

%Eduardo
% dat_mano = importdata('Eduardo\Derecho\Edu2_Mano_derecho_20230919-11_59_13_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Eduardo\Derecho\Edu2_Pie_derecho_20230919-11_59_13_AM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Eduardo\Izquierdo\Eduardo2_Mano_izquierdo_20230919-12_04_13_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Eduardo\Izquierdo\Eduardo2_Pie_izquierdo_20230919-12_04_13_PM.txt',delimiterIn,headerlinesIn);

%Silvia
% dat_mano = importdata('Silvia\Derecho\Silvia2_Mano_derecho_20230919-12_45_16_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Silvia\Derecho\Silvia2_Pie_derecho_20230919-12_45_16_PM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Silvia\Derecho\Silvia_Mano_derecho_20230919-12_43_21_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Silvia\Derecho\Silvia_Pie_derecho_20230919-12_43_21_PM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Silvia\Izquierdo\Silvia_Mano_izquierdo_20230919-12_48_14_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Silvia\Izquierdo\Silvia_Pie_izquierdo_20230919-12_48_14_PM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Silvia\Izquierdo\Silvia2_Mano_izquierdo_20230919-12_50_15_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Silvia\Izquierdo\Silvia2_Pie_izquierdo_20230919-12_50_15_PM.txt',delimiterIn,headerlinesIn);

%Jose María
% dat_mano = importdata('JoseMaria\Derecho\JM2_Mano_derecho_20230919-01_47_06_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('JoseMaria\Derecho\JM2_Pie_derecho_20230919-01_47_06_PM.txt',delimiterIn,headerlinesIn);
dat_mano = importdata('JoseMaria\Izquierdo\JM2_Mano_izquierdo_20230919-01_52_10_PM.txt',delimiterIn,headerlinesIn);
dat_pie = importdata('JoseMaria\Izquierdo\JM2_Pie_izquierdo_20230919-01_52_10_PM.txt',delimiterIn,headerlinesIn);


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
%der = diff(x);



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
figure(3)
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
bd = 0.875; pd = 1.26; pie_dxo = 0.205;
% bd = ((1.07874015748032*Alt) +(-92.8858267716535))/100;
% pd = ((0.001445*Alt^3)+(-0.7949*Alt^2)+(146.3*Alt)+(-8849))/100;
% pie = ((-0.0000723*Alt^3)+(0.0255*Alt^2)+(-2.0553*Alt)+(-10.4738))/100;
% pdpie = pd + pie;
%bd = ((0.5020*Alt) + 4.0650)/100;
%pd = (1.0e+03 * ((0.000000295981501*Alt^3) + (-0.000143553975761*Alt^2) + (0.023682633531528*Alt) + (-1.205723287846098)))/100;
% pie_dxo = ((0.094224148922606*Alt) + 4.628394746908063)/100;
pdpie = pd + pie_dxo;
%Lado izquierdo
bi = 0.805; pi = 1.255; pie_izq = 0.205;
% bi = ((0.702755905511811*Alt) + (-38.8018372703411))/100;
% pi = ((0.0121516062043507*Alt^3)+(-6.34068220945099*Alt^2)+(1102.75973317843*Alt)+(-63800.3151100434))/100; 
% pipie = pi + pie;
% bi = ((0.4417*Alt) + 8.5782)/100;
% pi = (1.0e+03 * ((0.000001584338902*Alt^3) + (-0.000791348111211*Alt^2) + (0.131817274842712*Alt) + (-7.200546489474088)))/100;
% pie_izq = ((0.101810531684305*Alt) + 3.182710697437190)/100;
pipie = pi + pie_izq;
%% VOP
PTT_mano = (locs_ppg)-(locs_ecg);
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







