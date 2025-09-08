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

MAE_dxo = sum(abs(ITB_dxo))/22
MAE_izq = sum(abs(ITB_izq))/22
MAE_total = (sum_ITB_dxo + sum_ITB_izq)/44

%Error cuadrático medio
MSE_dxo = (sum(ITB_dxo).^2)/22;
MSE_izq = (sum(ITB_izq).^2)/22;
MSE_total = ((sum(ITB_dxo).^2) + (sum(ITB_izq).^2))/44;

%Raíz del error cuadrático medio
RMSE_dxo = sqrt(MSE_dxo)
RMSE_izq = sqrt(MSE_izq)
RMSE_total = sqrt(MSE_total);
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



%% Gráfica Bland Altman
%ITB derecho
Promedio_dxo = (ITB_dxo_tra + ITB_dxo_dis) / 2;
figure(1)
subplot(2,1,1);
scatter(Promedio_dxo, ITB_dxo, 'filled');
xlabel('Promedio de las mediciones');
ylabel('Diferencia entre los métodos');
title('ITB derecho');
grid on;

% Agregar líneas para la media de las diferencias y los límites de acuerdo
media_diferencias = mean(ITB_dxo);
limite_superior = mean(ITB_dxo) + 1.96 * std(ITB_dxo);
limite_inferior = mean(ITB_dxo) - 1.96 * std(ITB_dxo);
hold on;
plot([0.95, 1.35], [media_diferencias, media_diferencias], 'r--', 'LineWidth', 2);
plot([0.95, 1.35], [limite_superior, limite_superior], 'k--', 'LineWidth', 1);
plot([0.95, 1.35], [limite_inferior, limite_inferior], 'k--', 'LineWidth', 1);
% legend({'Diferencia media', 'Límites de acuerdo'}, 'Location', 'best');
xlim([0.95 1.35]);
ylim([-0.2 0.35]);
hold off;


%ITB izquierdo
Promedio_izq = (ITB_izq_tra + ITB_izq_dis) / 2;
%figure(2)
subplot(2,1,2);
scatter(Promedio_izq, ITB_izq, 'filled');
xlabel('Promedio de las mediciones');
ylabel('Diferencia entre los métodos');
title('ITB izquierdo');
grid on;

% Agregar líneas para la media de las diferencias y los límites de acuerdo
media_diferencias2 = mean(ITB_izq);
limite_superior2 = mean(ITB_izq) + 1.96 * std(ITB_izq);
limite_inferior2 = mean(ITB_izq) - 1.96 * std(ITB_izq);
hold on;
plot([0.85, 1.35], [media_diferencias2, media_diferencias2], 'r--', 'LineWidth', 2);
plot([0.85, 1.35], [limite_superior2, limite_superior2], 'k--', 'LineWidth', 1);
plot([0.85, 1.35], [limite_inferior2, limite_inferior2], 'k--', 'LineWidth', 1);
xlim([0.85, 1.35]);
ylim([-0.25 0.4]);
% legend({'Diferencia media', 'Límites de acuerdo'}, 'Location', 'best');
hold off;


%ITB derecho
Promedio_dxo = (ITB_dxo_tra + ITB_dxo_dis) / 2;
figure(2)
subplot(2,1,1);
scatter(Promedio_dxo, ITB_dxo, 'filled');
xlabel('Average of measurements');
ylabel('Difference');
title('Right ABI');
grid on;

% Agregar líneas para la media de las diferencias y los límites de acuerdo
media_diferencias = mean(ITB_dxo);
limite_superior = mean(ITB_dxo) + 1.96 * std(ITB_dxo);
limite_inferior = mean(ITB_dxo) - 1.96 * std(ITB_dxo);
hold on;
plot([0.95, 1.35], [media_diferencias, media_diferencias], 'r--', 'LineWidth', 2);
plot([0.95, 1.35], [limite_superior, limite_superior], 'k--', 'LineWidth', 1);
plot([0.95, 1.35], [limite_inferior, limite_inferior], 'k--', 'LineWidth', 1);
% legend({'Diferencia media', 'Límites de acuerdo'}, 'Location', 'best');
xlim([0.95 1.35]);
ylim([-0.2 0.35]);
hold off;


%ITB izquierdo
Promedio_izq = (ITB_izq_tra + ITB_izq_dis) / 2;
%figure(2)
subplot(2,1,2);
scatter(Promedio_izq, ITB_izq, 'filled');
xlabel('Average of measurements');
ylabel('Difference');
title('Left ABI');
grid on;

% Agregar líneas para la media de las diferencias y los límites de acuerdo
media_diferencias2 = mean(ITB_izq);
limite_superior2 = mean(ITB_izq) + 1.96 * std(ITB_izq);
limite_inferior2 = mean(ITB_izq) - 1.96 * std(ITB_izq);
hold on;
plot([0.85, 1.35], [media_diferencias2, media_diferencias2], 'r--', 'LineWidth', 2);
plot([0.85, 1.35], [limite_superior2, limite_superior2], 'k--', 'LineWidth', 1);
plot([0.85, 1.35], [limite_inferior2, limite_inferior2], 'k--', 'LineWidth', 1);
xlim([0.85, 1.35]);
ylim([-0.25 0.4]);
% legend({'Diferencia media', 'Límites de acuerdo'}, 'Location', 'best');
hold off;

%% Bland Altman 2
figure(3)
scatter(ITB_dxo_tra,ITB_dxo,'filled');
xlabel('ITB tradicional');
ylabel('Diferencia entre los métodos');
title('Gráfico de Bland-Altman ITB dxo');
grid on;

media_diferencias3 = mean(ITB_dxo);
limite_superior3 = mean(ITB_dxo) + 1.96 * std(ITB_dxo);
limite_inferior3 = mean(ITB_dxo) - 1.96 * std(ITB_dxo);
hold on;
plot([0.95, 1.4], [media_diferencias3, media_diferencias3], 'r--', 'LineWidth', 2);
plot([0.95, 1.4], [limite_superior3, limite_superior3], 'k--', 'LineWidth', 1);
plot([0.95, 1.4], [limite_inferior3, limite_inferior3], 'k--', 'LineWidth', 1);
xlim([0.95, 1.4]);
ylim([-0.25 0.4]);
legend({'Diferencia media', 'Límites de acuerdo'}, 'Location', 'best');
hold off;


figure(4)
scatter(ITB_izq_tra,ITB_izq,'filled');
xlabel('ITB tradicional');
ylabel('Diferencia entre los métodos');
title('Gráfico de Bland-Altman ITB izq');
grid on;

media_diferencias4 = mean(ITB_izq);
limite_superior4 = mean(ITB_izq) + 1.96 * std(ITB_izq);
limite_inferior4 = mean(ITB_izq) - 1.96 * std(ITB_izq);
hold on;
plot([0.85, 1.4], [media_diferencias4, media_diferencias4], 'r--', 'LineWidth', 2);
plot([0.85, 1.4], [limite_superior4, limite_superior4], 'k--', 'LineWidth', 1);
plot([0.85, 1.4], [limite_inferior4, limite_inferior4], 'k--', 'LineWidth', 1);
xlim([0.85, 1.4]);
ylim([-0.25 0.4]);
legend({'Diferencia media', 'Límites de acuerdo'}, 'Location', 'best');
hold off;
