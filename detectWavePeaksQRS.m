%%%%% Arturo Bertomeu Motos 
function [oIdxQ, oIdxR, oIdxS] = detectWavePeaksQRS(iData,time)
% function [oIdxR] = detectWavePeaksQRS(iData,time)
%     Fs = 1600;
%     Ts = 1/Fs;
    %time = time*Ts;
    oIdxQ=[];
    oIdxR=[];
    oIdxS=[];
    t = min(iData)+0.5*(max(iData)-min(iData));
    i=1;
    while i < length(iData)
        if iData(i) > t
            if iData(i)> iData(i+1)
                oIdxR = [oIdxR, i];
                idxQ = i;
                idxS = i;
                while iData(idxQ-1) <= iData(idxQ)
                  idxQ = idxQ-1;
                end;
                oIdxQ = [oIdxQ, idxQ];
            
                while iData(idxS+1) <= iData(idxS)
                  idxS = idxS + 1;
               end;
               oIdxS = [oIdxS, idxS];
               i=idxS;
            end
        end
        i = i + 1;
    end
    figure(5)
    plot(time, iData);
    hold on;
    plot(time(oIdxR), iData(oIdxR), 'o', 'MarkerFaceColor', 'r');
    plot(time(oIdxS), iData(oIdxS), 'o', 'MarkerFaceColor', 'g');
    plot(time(oIdxQ), iData(oIdxQ), 'o', 'MarkerFaceColor', 'y');
    title('Identificación de picos Q-R-S')
    xlabel('Tiempo (segundos)')
    ylabel('Amplitud')
    legend('Señal ECG','R','S','Q');
    
                