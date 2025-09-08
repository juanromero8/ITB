close all; clear all; clc;
% ITB Tradicional

%Pacientes = [Josefa Romaldo Chen Antonio Gerardo ...
%             Lebda Sihen Eduardo Silvia JoseMaría ...
%             Monica Lidia Roberto ...
%             JoseManuel Manuel María Gilberto ...
%             Remedios ]

% Paciente = [1 2 3 4 5 ...
%             6 7 8 9 10 ...
%             11 12 13 ...
%             14 15 16 17 ...
%             18]';
% 
% ITB_dxo_tra = [1.03 1.02 1.18 1.30 1.19 ...
%                1.18 1.10 1.20 1.35 1.08...
%                1.14 1.11 1.07 ...
%                1.09 1.16 1.21 1.00 ... 
%                1.17]';
% 
% ITB_izq_tra = [1.12 1.01 1.20 1.30 1.19 ...
%                1.20 1.13 1.32 1.23 1.23 ...
%                1.14 1.11 1.14 ...
%                1.15 1.26 1.26 0.89 ...
%                1.05]';
% 
% % ITB dispositivo
% %
% ITB_dxo_dis = [1.0134 0.9760 1.2284 1.2779 0.9315 ...
%                1.1431 1.0828 0.9027 1.1151 0.9117 ...
%                0.9897 0.9070 1.1266 ...
%                1.0539 1.0791 1.1977 1.0032 ...
%                1.1184]';
% 
% 
% ITB_izq_dis = [1.1789 0.9942 1.1152 1.3159 0.9092 ...
%                1.0120 1.1535 1.1042 1.0875 1.0000 ...
%                1.0876 1.0771 0.9416 ...
%                1.2138 1.0708 1.1770 0.9066 ...
%                1.2875]'; 

%% ITB Tradicional

%Pacientes = [Josefa Romaldo Chen Antonio Gerardo ...
%             Lebda Sihen Eduardo Silvia JoseMaría ...
%             JuanFrancisco Monica Lidia Roberto ...
%             JoseManuel Manuel María Gilberto ...
%             Juan Jose Remedios Francisca ]

Paciente = [1 2 3 4 5 ...
            6 7 8 9 10 ...
            11 12 13 14 ...
            15 16 17 18 ...
            19 20 21 22]';

ITB_dxo_tra = [1.03 1.02 1.18 1.30 1.19 ...
               1.18 1.10 1.20 1.35 1.08...
               1.26 1.14 1.11 1.07 ...
               1.09 1.16 1.21 1.00 ... 
               1.30 1.21 1.17 1.18]';

ITB_izq_tra = [1.12 1.01 1.20 1.30 1.19 ...
               1.20 1.13 1.32 1.23 1.23 ...
               1.21 1.14 1.11 1.14 ...
               1.15 1.26 1.26 0.89 ...
               1.30 1.27 1.05 1.12]';

% ITB dispositivo
%
ITB_dxo_dis = [1.0827 0.9322 1.1318 1.3096 0.9315 ...
               1.0663 1.0182 1.1102 1.0714 0.9176 ...
               1.3485 1.0793 1.1068 1.1339 ...
               1.0627 1.0791 1.1989 1.0179 ...
               1.0636 1.1555 1.0810 0.9596]';


ITB_izq_dis = [1.1367 0.9737 1.1037 1.3485 0.9092 ...
               1.0053 1.1188 1.0993 1.0996 1.0000 ...
               1.3257 1.0142 1.0214 1.0612 ...
               1.2069 1.1121 1.1659 0.896 ...
               1.1361 1.2465 1.2452 1.2041]'; 

ITB_dxo = ITB_dxo_tra - ITB_dxo_dis;
ITB_izq = ITB_izq_tra - ITB_izq_dis;
%% Clasificados por género
close all; clear all; clc;
%Pacientes = [Josefa Chen Sihen Silvia Mónica Lidia María Remedios Francisca Romaldo Antonio Gerardo Lebda Eduardo JoseMaría JuanFrancisco Roberto JoseManuel Manuel Gilberto Juan Jose]

Paciente = [1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22]';

%ITB tradicional

ITB_dxo_tra = [1.03 1.18 1.10 1.35 1.14 1.11 1.21 1.17 1.18 1.02 1.30 1.19 1.18 1.20 1.08 1.26 1.07 1.09 1.16 1 1.3 1.21]';
ITB_izq_tra = [1.12 1.20 1.13 1.23 1.14 1.11 1.26 1.05 1.12 1.01 1.30 1.19 1.20 1.32 1.23 1.21 1.14 1.15 1.26 0.89 1.30 1.27]';

% ITB dispositivo

ITB_dxo_dis = [1.083 1.132 1.018 1.071 1.079 1.107 1.199 1.081 0.96 0.932 1.309 0.931 1.086 1.110 0.918 1.348 1.134 1.063 1.079 1.078 1.064 1.155]';
ITB_izq_dis = [1.137 1.104 1.118 1.099 1.014 1.021 1.166 1.245 1.204 0.974 1.348 0.909 1.005 1.099 1 1.326 1.061 1.207 1.112 0.896 1.136 1.246]';

ITB_dxo = ITB_dxo_tra - ITB_dxo_dis;
ITB_izq = ITB_izq_tra - ITB_izq_dis;


%Error absoluto medio
sum_ITB_dxo = sum(abs(ITB_dxo));
sum_ITB_izq = sum(abs(ITB_izq));

MAE_dxo = sum(abs(ITB_dxo))/22;
MAE_izq = sum(abs(ITB_izq))/22;
MAE_total = (sum_ITB_dxo + sum_ITB_izq)/44;

%Error cuadrático medio
MSE_dxo = (sum(ITB_dxo).^2)/22;
MSE_izq = (sum(ITB_izq).^2)/22;
MSE_total = ((sum(ITB_dxo).^2) + (sum(ITB_izq).^2))/44;

%Raíz del error cuadrático medio
RMSE_dxo = sqrt(MSE_dxo)
RMSE_izq = sqrt(MSE_izq)
RMSE_total = sqrt(MSE_total)
% 
% %Error absoluto medio mujeres
% ITB_dxo_mujeres = sum(abs(ITB_dxo(1:9)));
% ITB_izq_mujeres = sum(abs(ITB_izq(1:9)));
% 
% MAE_dxo_m = sum(abs(ITB_dxo_mujeres))/9
% MAE_izq_m = sum(abs(ITB_izq_mujeres))/9
% MAE_total_m = (ITB_dxo_mujeres + ITB_izq_mujeres)/18
% 
% %Error absoluto medio hombres
% ITB_dxo_hombres = sum(abs(ITB_dxo(10:22)));
% ITB_izq_hombres = sum(abs(ITB_izq(10:22)));
% 
% MAE_dxo_h = sum(abs(ITB_dxo_hombres))/13
% MAE_izq_h = sum(abs(ITB_izq_hombres))/13
% MAE_total_h = (ITB_dxo_hombres + ITB_izq_hombres)/26

%Coeficiente de correlación de Pearson (r)

% r_dxo = corrcoef(ITB_dxo_tra,ITB_dxo_dis)
% r_izq = corrcoef(ITB_izq_tra,ITB_izq_dis)

%%
figure(1)

%Gráfico de puntos
title('Diferencia de medida del ITB Derecho e Izquierdo')
subplot(2,1,1);


% stem(Paciente,ITB_dxo,'LineStyle','-.',...
%     'MarkerFaceColor','red',...
%     'MarkerEdgeColor','red');
plot(Paciente, ITB_dxo, 'r*',LineWidth=3)

yline(0.1,'k-.',LineWidth=1)
yline(-0.1,'k-.',LineWidth=1)
xlim([0.5 22.5])
ylim([-0.3 0.3])
xticks(Paciente)
title('ITB derecho')
xlabel('Sujeto')
ylabel('Diferencia')
grid on
hold on
subplot(2,1,2);
%grid on
plot(Paciente, ITB_izq, 'r*',LineWidth=3)
% stem(Paciente,ITB_izq,'LineStyle','-.',...
%     'MarkerFaceColor','red',...
%     'MarkerEdgeColor','red');
yline(0.1,'k-.',LineWidth=1)
yline(-0.1,'k-.',LineWidth=1)
xlim([0.5 22.5])
ylim([-0.3 0.3])
xticks(Paciente)
title('ITB izquierdo')
xlabel('Sujeto')
ylabel('Diferencia')
grid on
hold off

figure(2)
grid on
%Gráfico de puntos
title('Diferencia de medida del ITB Derecho e Izquierdo')
subplot(2,1,1);


% stem(Paciente,ITB_dxo,'LineStyle','-.',...
%     'MarkerFaceColor','red',...
%     'MarkerEdgeColor','red');
plot(Paciente, ITB_dxo, 'r*',LineWidth=3)
yline(0.1,'k-.',LineWidth=1)
yline(-0.1,'k-.',LineWidth=1)
xlim([0.5 22.5])
ylim([-0.3 0.3])
xticks(Paciente)
title('Right ABI')
xlabel('Subject')
ylabel('Difference')
grid on
hold on
subplot(2,1,2);

plot(Paciente, ITB_izq, 'r*',LineWidth=3)
% stem(Paciente,ITB_izq,'LineStyle','-.',...
%     'MarkerFaceColor','red',...
%     'MarkerEdgeColor','red');
yline(0.1,'k-.',LineWidth=1)
yline(-0.1,'k-.',LineWidth=1)
xlim([0.5 22.5])
ylim([-0.3 0.3])
xticks(Paciente)
title('Left ABI')
xlabel('Subject')
ylabel('Difference')
grid on
hold off


%% Poster CAIED
% Paciente = [1 2 3 4 5 ...
%             6 7 8 9 10 ...
%             11 12 13 ...
%             14 15 16 17 ...
%             18]';
% 
% ITB_dxo_tra = [1.03 1.02 1.18 1.30 1.19 ...
%                1.18 1.10 1.20 1.35 1.08...
%                1.14 1.11 1.07 ...
%                1.09 1.16 1.21 1.00 ... 
%                1.17]';
% 
% ITB_izq_tra = [1.12 1.01 1.20 1.30 1.19 ...
%                1.20 1.13 1.32 1.23 1.23 ...
%                1.14 1.11 1.14 ...
%                1.15 1.26 1.26 0.89 ...
%                1.05]';
% 
% % ITB dispositivo
% %
% ITB_dxo_dis = [1.0134 0.9760 1.2284 1.2779 1.19315 ...
%                1.1431 1.0828 1.19027 1.251 0.9117 ...
%                0.9897 0.9070 1.1266 ...
%                1.0539 1.0791 1.1977 1.0032 ...
%                1.1184]';
% 
% 
% ITB_izq_dis = [1.1789 0.9942 1.1152 1.3159 1.19092 ...
%                1.2120 1.1535 1.1042 1.0875 1.0000 ...
%                1.0876 1.0771 0.9416 ...
%                1.2138 1.1708 1.1770 0.9066 ...
%                1.0875]'; 
% 
% % Diferencia
% 
% ITB_dxo = ITB_dxo_tra - ITB_dxo_dis;
% ITB_izq = ITB_izq_tra - ITB_izq_dis;

%% Gráficas
% figure(1)
% plot(Paciente, ITB_dxo, 'r*',LineWidth=3)
% yline(0.1,'b--')
% yline(0)
% yline(-0.1,'b--')
% xlim([0 18.5])
% ylim([-0.25 0.25])
% xticks(Paciente)
% title('Diferencia de medida del ITB Derecho')
% xlabel('Paciente')
% ylabel('Diferencia')
% 
% figure(2)
% plot(Paciente, ITB_izq, 'r*',LineWidth=3)
% yline(0.1,'b--')
% yline(0)
% yline(-0.1,'b--')
% xlim([0 18.5])
% ylim([-0.25 0.25])
% xticks(Paciente)
% title('Diferencia de medida del ITB Izquierdo')
% xlabel('Paciente')
% ylabel('Diferencia')

%% Gráfica CAIED
figure(3)
plot(Paciente, ITB_dxo, 'r*',LineWidth=3)
hold on
plot(Paciente, ITB_izq, 'b*',LineWidth=3)
yline(0.1,'k--')
yline(0)
yline(-0.1,'k--')
xlim([0 22.5])
ylim([-0.3 0.3])
xticks(Paciente)
title('Diferencia de medida del ITB Derecho e Izquierdo')
legend('ITB derecho','ITB izquierdo')
xlabel('Paciente')
ylabel('Diferencia')

figure(4)
plot(Paciente, ITB_dxo, 'r-*',LineWidth=1)
hold on
plot(Paciente, ITB_izq, 'b-*',LineWidth=1)
yline(0.1,'k--')
yline(0)
yline(-0.1,'k--')
xlim([0 18.5])
ylim([-0.3 0.3])
xticks(Paciente)
title('Diferencia de medida del ITB Derecho e Izquierdo')
legend('ITB derecho','ITB izquierdo')
xlabel('Paciente')
ylabel('Diferencia')


%%
% Datos
figure(6)
% Datos
x = 1:5;
y = [2, -4, 1, -3, 5]; % Datos con valores negativos

% Gráfico de líneas verticales
plot([x; x], [zeros(size(y)); y], 'k--');

title('Líneas Verticales Conectando Eje X con Eje Y');
xlabel('Eje X');
ylabel('Eje Y');
grid on;
%%
figure(5)
%Gráfico de puntos
title('Diferencia de medida del ITB Derecho e Izquierdo')
subplot(2,1,1);

% stem(Paciente,ITB_dxo,'LineStyle','-.',...
%     'MarkerFaceColor','red',...
%     'MarkerEdgeColor','red');
plot(Paciente, ITB_dxo, 'r*',LineWidth=3)
yline(0.1,'k-.')
yline(-0.1,'k-.')
xlim([0.5 22.5])
ylim([-0.3 0.3])
xticks(Paciente)
title('ITB derecho')
xlabel('Paciente')
ylabel('Diferencia')
hold on
subplot(2,1,2);
plot(Paciente, ITB_izq, 'r*',LineWidth=3)
% stem(Paciente,ITB_izq,'LineStyle','-.',...
%     'MarkerFaceColor','red',...
%     'MarkerEdgeColor','red');
yline(0.1,'k-.')
yline(-0.1,'k-.')
xlim([0.5 22.5])
ylim([-0.3 0.3])
xticks(Paciente)
title('ITB izquierdo')
xlabel('Paciente')
ylabel('Diferencia')
hold off
