clear all; close all; clc;
%%
%ITB dxo
ecg = 54.3601;
ppgm = 54.7181;
ppgp = 54.9495;
%Lado dxo
bd = 0.83; pd = 1.34; pie_dxo = 0.22;
pdpie = pd + pie_dxo;
% ITB dxo
VOP_mano_dxa = bd/(ecg-ppgm);
VOP_pie_dxo = pdpie/(ecg-ppgp);
ITB_dxo = VOP_pie_dxo/VOP_mano_dxa
ITB_dxo2 = VOP_mano_dxa / VOP_pie_dxo
%%
%ITB izq
ecg= 54.2338;
ppgm = 54.5732;
ppgp = 54.8431;
%Lado izq
bi = 0.925; pi = 1.34; pie_izq = 0.22;
pipie = pi + pie_izq;
VOP_mano_izq = bi/(ecg-ppgm);
VOP_pie_izq = pipie/(ecg-ppgp);
%ITB
ITB_izq = VOP_pie_izq/VOP_mano_izq
ITB_izq2 = VOP_mano_izq / VOP_pie_izq
%% Media
ITB1 = 0.9837; 
ITB2 = 0.9071;
ITB3 = 0.9394;
Media = (ITB1 + ITB2 + ITB3) / 3
% Media2
ITB11 = 1.0165; 
ITB22 = 1.1025;
ITB33 = 1.0645;
Media2 = (ITB11 + ITB22 + ITB33) / 3