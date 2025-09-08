clear all; close all; clc;
%%
%ITB dxo
ecg = 14.936;
ppgm = 15.2671;
ppgp = 15.4387;
%Lado dxo
bd = 0.875; pd = 1.26; pie_dxo = 0.205;
pdpie = pd + pie_dxo;
% ITB dxo
VOP_mano_dxa = bd/(ecg-ppgm);
VOP_pie_dxo = pdpie/(ecg-ppgp);
ITB_dxo = VOP_pie_dxo/VOP_mano_dxa
ITB_dxo2 = VOP_mano_dxa / VOP_pie_dxo
%%
%ITB izq
ecg = 44.2305;
ppgm = 44.5338;
ppgp = 44.7473;
%Lado izq
bi = 0.805; pi = 1.255; pie_izq = 0.205;
pipie = pi + pie_izq;
VOP_mano_izq = bi/(ecg-ppgm);
VOP_pie_izq = pipie/(ecg-ppgp);
%ITB
ITB_izq = VOP_pie_izq / VOP_mano_izq
ITB_izq2 = VOP_mano_izq / VOP_pie_izq
%% Media
ITB1 = 1.1212; 
ITB2 = 1.0644;
ITB3 = 1.0406;
Media = (ITB1 + ITB2 + ITB3) / 3
% Media2
ITB11 = 0.8919; 
ITB22 = 0.9395;
ITB33 = 0.9610;
Media2 = (ITB11 + ITB22 + ITB33) / 3