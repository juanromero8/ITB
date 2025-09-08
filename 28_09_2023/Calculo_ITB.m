clear all; close all; clc;
% cargas datos
delimiterIn = ',';
headerlinesIn = 0;
% Francisca
% dat_mano = importdata('Francisca\Derecho\Francisca_Mano_der_20230928-01_18_14_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Francisca\Derecho\Francisca_Pie_der_20230928-01_18_14_PM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Francisca\Derecho\Francisca2_Mano_der_20230928-01_20_16_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Francisca\Derecho\Francisca2_Pie_der_20230928-01_20_16_PM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Francisca\Izquierdo\Francisca2_Mano_izq_20230928-01_25_38_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Francisca\Izquierdo\Francisca2_Pie_izq_20230928-01_25_38_PM.txt',delimiterIn,headerlinesIn);

%Jose 
% dat_mano = importdata('Jose\Derecho\Jose2_Mano_der_20230928-11_31_53_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Jose\Derecho\Jose2_Pie_der_20230928-11_31_53_AM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Jose\Izquierdo\Jose2_Mano_izq_20230928-11_27_05_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Jose\Izquierdo\Jose2_Pie_izq_20230928-11_27_05_AM.txt',delimiterIn,headerlinesIn);

%Juan
% dat_mano = importdata('Juan\Derecho\Juan3_Mano_der_20230928-10_47_53_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Juan\Derecho\Juan3_Pie_der_20230928-10_47_53_AM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Juan\Izquierdo\Juan2_Mano_izq_20230928-10_52_35_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Juan\Izquierdo\Juan2_Pie_izq_20230928-10_52_35_AM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Juan\Izquierdo\Juan3_Mano_izq_20230928-10_54_01_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Juan\Izquierdo\Juan3_Pie_izq_20230928-10_54_01_AM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Juan\Izquierdo\juan4_Mano_izq_20230928-10_55_23_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Juan\Izquierdo\juan4_Pie_izq_20230928-10_55_23_AM.txt',delimiterIn,headerlinesIn);


% Remedios
% dat_mano = importdata('Remedios\Derecho\Reme_Mano_der_20230928-12_07_19_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Remedios\Derecho\Reme_Pie_der_20230928-12_07_19_PM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Remedios\Derecho\Reme2_Mano_der_20230928-12_08_49_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Remedios\Derecho\Reme2_Pie_der_20230928-12_08_49_PM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Remedios\Izquierdo\Reme_Mano_izq_20230928-12_14_17_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Remedios\Izquierdo\Reme_Pie_izq_20230928-12_14_17_PM.txt',delimiterIn,headerlinesIn);
% dat_mano = importdata('Remedios\Izquierdo\Reme2_Mano_izq_20230928-12_12_21_PM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('Remedios\Izquierdo\Reme2_Pie_izq_20230928-12_12_21_PM.txt',delimiterIn,headerlinesIn);



% Filtro de datos
%Mano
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

% figure(7)
% plot(time_mano,ECG_mano(F*LD:(F*LI)));
% title('Raw ECG')

figure(8)
plot(time_mano,w);
hold on
plot(time_pie,z);
title('PPG Pie')
%%
% figure(10)
% plot(x)
% hold on
% plot(der)
% hold on
% plot(zeros(1,length(x)),'k')
% xmax = max(x);
% xpicos = zeros(length(x));
% for i = 1:length(x)
%     if (x(i)>xmax*0.8)
%         xpicos(i)=x(i);
%     end
% end
% 
% figure(11)
% plot(xpicos)
% 
% ypicos = diff(xpicos);
% hold on
% plot(ypicos);
% plot(zeros(1,length(x)),'k')
% 
% picos = [];
% for j = 2:length(ypicos)
%     if ypicos(j)<=0 && ypicos(j-1)>0
%         picos = [picos j];
%     end
% end
% 
% figure(12)
% plot(der)
% hold on
% plot(picos,der(picos), '*r')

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
[pks_ecg,locs_ecg]=findpeaks(w,time_mano(1:end),'MinPeakDistance',tss-0.1);
findpeaks(x,time_mano(1:end),'MinPeakDistance',tss-0.1);
hold on
[pks_ppg,locs_ppg_pie]=findpeaks(z,time_pie,'MinPeakDistance',tss-0.1);
findpeaks(z,time_pie,'MinPeakDistance',tss-0.1);
title('Pie');
%
% Longitud de las arterias
%Alt = 163;
%Lado derecho
bd = 0.775; pd = 1.145; pie_dxo = 0.21;
% bd = ((1.07874015748032*Alt) +(-92.8858267716535))/100;
% pd = ((0.001445*Alt^3)+(-0.7949*Alt^2)+(146.3*Alt)+(-8849))/100;
% pie = ((-0.0000723*Alt^3)+(0.0255*Alt^2)+(-2.0553*Alt)+(-10.4738))/100;
% pdpie = pd + pie;
%bd = ((0.5020*Alt) + 4.0650)/100;
%pd = (1.0e+03 * ((0.000000295981501*Alt^3) + (-0.000143553975761*Alt^2) + (0.023682633531528*Alt) + (-1.205723287846098)))/100;
% pie_dxo = ((0.094224148922606*Alt) + 4.628394746908063)/100;
pdpie = pd + pie_dxo;
%Lado izquierdo
bi = 0.735; pi = 1.13; pie_izq = 0.21;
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







