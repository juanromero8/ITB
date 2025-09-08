function [HR, tiempo, vectorT, tss] = computerHeratBeat(iTime, iIdx,F)
    vectorT = [];
    vectorF = [];
    
    for i=1:(length(iIdx)-1)
        tiempo = (iIdx(i+1)-iIdx(i))/F;
        freq = 1/tiempo;
        vectorT = [vectorT, tiempo];
        vectorF = [vectorF, freq];
        
    end
    
    HR = 60/mean(vectorT);
    tss = HR/60;
    tss = 1 / tss;
    tss = tss - (tss*0.15);
end
    
    