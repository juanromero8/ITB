clear all; close all; clc;
% cargas datos
delimiterIn = ',';
headerlinesIn = 0;


% dat_mano = importdata('JF4_Mano_der_20230921-10_37_46_AM.txt',delimiterIn,headerlinesIn);
% dat_pie = importdata('JF4_Pie_der_20230921-10_37_46_AM.txt',delimiterIn,headerlinesIn);

dat_mano = importdata('data2_Daniel_Junio 9.txt',delimiterIn,headerlinesIn);
dat_pie = importdata('data1_Daniel_Junio 9.txt',delimiterIn,headerlinesIn);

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

x = smoothdata(filterECG_mano,'movmean','SmoothingFactor',0.25,'SamplePoints',time_mano);
y = smoothdata(filterPPG_mano,'lowess','SmoothingFactor',0.25,'SamplePoints',time_mano);
%z = smoothdata(filterPPG_pie,'lowess','SmoothingFactor',0.35,'SamplePoints',time_pie);
z = smoothdata(filterPPG_pie,'movmean');
der = diff(x);

%% ECG
w = w/1000; %Normaliza el valor de la amplitud en voltios (V)
tm = time_mano(1:end-1); %Vector de tiempo
wt = modwt(w,4,'sym4'); %4-level undecimatd DWT utilizando sym4 (Descomposición de la señal en los 4 coeficientes)
wtrec = zeros(size(wt));
wtrec(2:4,:) = wt(2:4,:); %Se obtiene el resultado de la descomposición correspondiente a los coeficientes d2 y d4
v = imodwt(wtrec,'sym4');%Se reconstruye la señal con lo correspondiente a los coeficientes d2 y d4
v = abs(v).^2; %Cuadrado de la magnitud de la señal
% v = abs(v);
filterder = lowpass(v,0.15, F);
avg = mean(v); %La media del cuadrado de la magnitud se usa como límite para la identificación de los picos de la señal
[Rpeaks,locs] = findpeaks(v(1:end-1),tm,'MinPeakHeight',4*avg,'MinPeakDistance',0.150); %3*avg  ----  0.150

%HR
nohb = length(locs); %Número de pulsos
timelimit = length(der)/F;
HR = (nohb*60)/timelimit;
tss = HR/60;
tss = 1 / tss;
tss = tss - (tss*0.15);

%% PPG mano
wname = 'sym4';
level = 5;
sorh = 's';
thr = 4.5;
[sigden_mano,~,~,perf1,perfl3] = wdencmp('gbl',filterPPG_mano,wname,level,thr,sorh,1);
res1 = filterPPG_mano - sigden_mano;

%% PPG pie
% wname = 'sym4';
% level = 5;
% sorh = 's';
% thr = 4.5;
[sigden_pie,~,~,perf11,perfl33] = wdencmp('gbl',filterPPG_pie,wname,level,thr,sorh,1);
res2 = filterPPG_pie - sigden_pie;

figure(1);
subplot(211);
plot(time_mano, filterPPG_mano,'r');
hold on;
plot(time_mano, sigden_mano,'b');
subplot(212);
plot(time_pie, filterPPG_pie,'r');
hold on;
plot(time_pie, sigden_pie,'b');

%% Picos mano
[pks_ppg,locs_ppg]=findpeaks(sigden_mano,time_mano,'MinPeakDistance',tss-0.1);
figure(2)
% plot(tm,(v(1:end-1)/10))
plot(tm,(v(1:end-1)*100))
hold on
plot(locs,Rpeaks*100,'v','markerfacecolor',[0 0.4470 0.7410],'MarkerEdgeColor',[0 0.4470 0.7410]);
axis tight
hold on
% plot(time_mano, y/10, 'Color',[0.8500 0.3250 0.0980])
plot(time_mano, sigden_mano/5,'r')
hold on
% plot(locs_ppg,pks_ppg/10,'v','MarkerEdgeColor',[1 0 0],'MarkerFaceColor',[1 0 0]);
plot(locs_ppg,pks_ppg/5,'v','MarkerEdgeColor',[1 0 0],'MarkerFaceColor',[1 0 0]);
%ylim([min((y/10)-0.1) max((v/10)+0.1)])
legend('ECG','R peaks','PPG','S peaks')
xlabel('Time(seconds)')
ylabel('Amplitude')
title('Hand');

%% Picos pie
[pks_ppg_pie,locs_ppg_pie]=findpeaks(sigden_pie,time_pie,'MinPeakDistance',tss-0.1);
figure(3)
% plot(tm,(v(1:end-1)/10))
plot(tm,(v(1:end-1)*100))
hold on
plot(locs,Rpeaks*100,'v','markerfacecolor',[0 0.4470 0.7410],'MarkerEdgeColor',[0 0.4470 0.7410]);
axis tight
hold on
% plot(time_mano, y/10, 'Color',[0.8500 0.3250 0.0980])
plot(time_pie, sigden_pie*5,'r')
hold on
% plot(locs_ppg,pks_ppg/10,'v','MarkerEdgeColor',[1 0 0],'MarkerFaceColor',[1 0 0]);
plot(locs_ppg_pie,pks_ppg_pie*5,'v','MarkerEdgeColor',[1 0 0],'MarkerFaceColor',[1 0 0]);
%ylim([min((y/10)-0.1) max((v/10)+0.1)])
legend('ECG','R peaks','PPG','S peaks')
xlabel('Time(seconds)')
ylabel('Amplitude')
title('Foot');

%% Longitud de las arterias 
Alt = 1.78;
ra = (-0.5263*Alt^2) + (2.201*Alt) - 1.311;
la = (-0.5018*Alt^2) + (2.083*Alt) - 1.245;
ar = (-0.3993*Alt^2) + (1.967*Alt) - 0.8949;
al = (-0.5543*Alt^2) + (2.488*Alt) - 1.336;
pa = (-0.2921*Alt^2) + (1.055*Alt) - 0.736;
pdpie = ar + pa;
pipie = al + pa;

%% Velocidad de la onda de pulso
%PTT Mano
% if length(locs_ppg)==length(locs)%Vectores de igual tamaño
%     PTT_mano = (locs_ppg(1:end)-locs(1:end));
%     PTT_mano = sort(PTT_mano);
%     PTT_mano = PTT_mano(3:end-3);
%     if PTT_mano < 0 %PPG inicia antes que el ECG, se organiza quitando el primer datos de ppg y el ultimo de ecg
%         locs_ppg = locs_ppg(2:end);
%         locs = locs(1:end-1);
%         PTT_mano = (locs_ppg(1:end)-locs(1:end));
%         PTT_mano = sort(PTT_mano);
%         PTT_mano = PTT_mano(3:end-3);
%     end
% else
%     if length(locs_ppg) > length(locs) %Vectores de tamaños diferentes
%         if locs_ppg(1) < locs(1) %El valor de ecg es mayor que el de ppg, por tanto se quita el primer dato de ppg para que empiece el ecg
%             locs_ppg = locs_ppg(2:end);
%             locs = locs(1:end);
%             PTT_mano = (locs_ppg(1:end)-locs(1:end));
%             PTT_mano = sort(PTT_mano);
%             PTT_mano = PTT_mano(3:end-3);
%         else 
%             locs_ppg = 0;
%             locs = 0;
%         end
%     elseif length(locs_ppg) < length(locs) %Vectores de tamaño diferente, el vector de ecg es mas grande que el de ppg, se quita el ultimo dato de ecg
%         if locs_ppg(end) < locs(end)
%             locs_ppg = locs_ppg(1:end);
%             locs = locs(1:end-1);
%             PTT_mano = (locs_ppg(1:end)-locs(1:end));
%             PTT_mano = sort(PTT_mano);
%             PTT_mano = PTT_mano(3:end-3);
%         else
%             locs_ppg = 0;
%             locs = 0;
%         end   
%     end
% end
% %%
% %PTT_pie
% if length(locs_ppg_pie)==length(locs)%Vectores de igual tamaño
%     PTT_pie = (locs_ppg_pie(1:end)-locs(1:end));
%     PTT_pie = sort(PTT_pie);
%     PTT_pie = PTT_pie(3:end-3);
%     if PTT_pie < 0 %PPG inicia antes que el ECG, se organiza quitando el primer datos de ppg y el ultimo de ecg
%         locs_ppg_pie = locs_ppg_pie(2:end);
%         locs = locs(1:end-1);
%         PTT_pie = (locs_ppg_pie(1:end)-locs(1:end));
%         PTT_pie = sort(PTT_pie);
%         PTT_pie = PTT_pie(3:end-3);
%     end
% else
%     if length(locs_ppg_pie) > length(locs) %Vectores de tamaños diferentes
%         if locs_ppg_pie(1) < locs(1) %El valor de ecg es mayor que el de ppg, por tanto se quita el primer dato de ppg para que empiece el ecg
%             locs_ppg_pie = locs_ppg_pie(2:end);
%             locs = locs(1:end);
%             PTT_pie = (locs_ppg_pie(1:end)-locs(1:end));
%             PTT_pie = sort(PTT_pie);
%             PTT_pie = PTT_pie(3:end-3);
%         else 
%             locs_ppg_pie = 0;
%             locs = 0;
%         end
%     elseif length(locs_ppg_pie) < length(locs) %Vectores de tamaño diferente, el vector de ecg es mas grande que el de ppg, se quita el ultimo dato de ecg
%             
%         %if locs_ppg_pie(end) < locs_ecg(end)
%             locs_ppg_pie = locs_ppg_pie(1:end);
%             locs = locs(1:end-1);
%             PTT_pie = (locs_ppg_pie(1:end)-locs(1:end));
%             PTT_pie = sort(PTT_pie);
%             PTT_pie = PTT_pie(3:end-3);
% %         else
% %             locs_ppg_pie = 0;
% %             locs_ecg = 0;
%          %end   
%     end
% end

%% VOP
PTT_mano = (locs_ppg(3:8))-(locs(3:(8)));
PTT_pie = (locs_ppg_pie(3:8))-(locs(3:(8)));
VOP_mano_dxa = ra/mean(PTT_mano);
VOP_pie_dxo = pdpie/mean(PTT_pie);
VOP_mano_izq = la/mean(PTT_mano);
VOP_pie_izq = pipie/mean(PTT_pie);

%% ITB
ITB_dxo = VOP_pie_dxo / VOP_mano_dxa;
ITB_izq = VOP_pie_izq / VOP_mano_izq;


