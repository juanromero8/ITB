close all; clear all; clc;
%% brazo dxo
Estatura = [153 153.5 163 164 187.5];
bd = [79 80.5 85 91 97];
ec_bd = polyfit(Estatura,bd,1)
LA_bd = polyval(ec_bd,Estatura)
plot(Estatura,bd,Estatura,LA_bd)
polyval(ec_bd,153) % longitud del brazo derecho para una estatura

%% brazo izq
Estatura = [153 153.5 163 164 187.5];
bi = [75 77 77.5 85 91];
ec_bi = polyfit(Estatura,bi,1)
LA_bi = polyval(ec_bi,Estatura)
plot(Estatura,bi,Estatura,LA_bi)
polyval(ec_bi,160) % longitud del brazo izquierdo para una estatura

%% pierna dxa
Estatura = [153 153.5 163 164 187.5];
pd = [117 118 122 123 139];
ec_pd = polyfit(Estatura,pd,3)
LA_pd = polyval(ec_pd,Estatura)
plot(Estatura,pd,Estatura,LA_pd)
polyval(ec_pd,160) % longitud de la pierna dxa para una estatura

%% pierna izq
Estatura = [153 153.5 163 164 187.5];
pi = [117 118 121.5 122 138];
ec_pi = polyfit(Estatura,pi,3)
LA_pi = polyval(ec_pi,Estatura)
plot(Estatura,pi,Estatura,LA_pi)
polyval(ec_pi,153) % longitud de la pierna dxa para una estatura

%% pie dxo
Estatura = [153 153.5 163 164 187.5];
pie_dxo = [18.5 19 20 21 22];
ec_pie = polyfit(Estatura,pie_dxo,1)
LA_pie = polyval(ec_pie,Estatura)
plot(Estatura,pie_dxo,Estatura,LA_pie)
polyval(ec_pie,175) % longitud del pie para una estatura
%% pie izq
Estatura = [153 153.5 163 164 187.5];
pie_izq = [17.5 19.5 20 20.5 22];
ec_pie_izq = polyfit(Estatura,pie_izq,1)
LA_pie_izq = polyval(ec_pie_izq,Estatura)
plot(Estatura,pie_izq,Estatura,LA_pie_izq)

%%
% %% Ext derecha
% Estatura = [162 162 163 164 170 171 175 180 183];
% ext_der = [102 107.5 115 119 123.5 126.5 128.5 132 133.5];
% ec_ext_der = polyfit(Estatura,ext_der,3)
% LA_ext_der = polyval(ec_ext_der,Estatura)
% plot(Estatura,ext_der,Estatura,LA_ext_der)
% % polyval(ec_ext_der,175) % longitud de la pierna dxa para una estatura
% 
% %% Ext izq
% Estatura = [162 162 163 164 170 171 175 180 183];
% ext_izq = [99 105.5 114 116 121.5 122.5 126.5 127 132];
% ec_ext_izq = polyfit(Estatura,ext_izq,3)
% LA_ext_izq = polyval(ec_ext_izq,Estatura)
% plot(Estatura,ext_izq,Estatura,LA_ext_izq)
% % polyval(ec_ext_izq,175) % longitud de la pierna izq para una estatura

