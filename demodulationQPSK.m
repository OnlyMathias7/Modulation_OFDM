function bits_recus = demodulationQPSK ( symboles )
% symboles : vecteur de symboles QPSK recus
% bits_recus : vecteur de bits estimes

% A COMPLETER
% Decision au plus proche voisin
% 1. Determiner le quadrant de chaque symbole
% 2. Mapper sur les bits correspondants
    
switch num2str(symboles)
    case '(1+1*j)/sqrt(2)'
         bits_recus = [0;0];
    case '(1-1*j)/sqrt(2)'
         bits_recus = [0;1];
    case '(-1+1*j)/sqrt(2'
         bits_recus = [1;0];
    case '(-1+1*j)/sqrt(2)'
         bits_recus = [1;1];
end
end
