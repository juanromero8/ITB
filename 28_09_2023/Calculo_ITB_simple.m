clear all; close all; clc;
%%
%ITB dxo
ecg= 29.2947;
ppgm = 29.6248;
ppgp = 29.8825;
%Lado dxo
bd = 0.835; pd = 1.19; pie_dxo = 0.185;
pdpie = pd + pie_dxo;
% ITB dxo
VOP_mano_dxa = bd/(ecg-ppgm);
VOP_pie_dxo = pdpie/(ecg-ppgp);
ITB_dxo = VOP_pie_dxo/VOP_mano_dxa
%%
%ITB izq
ecg= 49.0466;
ppgm = 49.4832;
ppgp = 49.6826;
%Lado izq
bi = 0.76; pi = 1.185; pie_izq = 0.185;
pipie = pi + pie_izq;
VOP_mano_izq = bi/(ecg-ppgm);
VOP_pie_izq = pipie/(ecg-ppgp);
%ITB
ITB_izq = VOP_pie_izq/VOP_mano_izq

%% Media
ITB1 = 1.1501; 
ITB2 = 1.2246;
ITB3 = 1.2375;
Media = (ITB1 + ITB2 + ITB3) / 3