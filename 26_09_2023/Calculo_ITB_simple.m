clear all; close all; clc;
%%
%ITB dxo
ecg= 51.8257;
ppgm = 52.179;
ppgp = 52.4146;
%Lado dxo
bd = 0.93; pd = 1.305; pie_dxo = 0.21;
pdpie = pd + pie_dxo;
% ITB dxo
VOP_mano_dxa = bd/(ecg-ppgm);
VOP_pie_dxo = pdpie/(ecg-ppgp);
ITB_dxo = VOP_pie_dxo/VOP_mano_dxa
ITB_dxo2 = VOP_mano_dxa / VOP_pie_dxo
%%
%ITB izq
ecg= 51.8655;
ppgm = 52.1723;
ppgp = 52.4407;
%Lado izq
bi = 0.875; pi = 1.30; pie_izq = 0.215;
pipie = pi + pie_izq;
VOP_mano_izq = bi/(ecg-ppgm);
VOP_pie_izq = pipie/(ecg-ppgp);
%ITB
ITB_izq = VOP_pie_izq/VOP_mano_izq
ITB_izq2 = VOP_mano_izq / VOP_pie_izq
%% Media
ITB1 = 0.8094; 
ITB2 = 0.8612;
ITB3 = 0.9235;
Media = (ITB1 + ITB2 + ITB3) / 3