clear all; close all; clc;
%%
%ITB dxo
ecg= 49.9179;
ppgm = 50.2727;
ppgp = 50.556;
%Lado dxo
bd = 0.97; pd = 1.39; pie_dxo = 0.22;
pdpie = pd + pie_dxo;
% ITB dxo
VOP_mano_dxa = bd/(ecg-ppgm);
VOP_pie_dxo = pdpie/(ecg-ppgp);
ITB_dxo = VOP_pie_dxo/VOP_mano_dxa
%%
%ITB izq
ecg= 53.3;
ppgm = 53.5966;
ppgp = 53.8973;
%Lado izq
bi = 0.91; pi = 1.38; pie_izq = 0.22;
pipie = pi + pie_izq;
VOP_mano_izq = bi/(ecg-ppgm);
VOP_pie_izq = pipie/(ecg-ppgp);
%ITB
ITB_izq = VOP_pie_izq/VOP_mano_izq

%% Media
ITB1 = 0.8748; 
ITB2 = 0.8945;
ITB3 = 0.8731;
Media = (ITB1 + ITB2 + ITB3) / 3