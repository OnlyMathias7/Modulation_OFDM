function symboles_recus = demodulationOFDM ( signal_temporel, N )
% signal_temporel : signal OFDM dans le domaine temporel
% symboles_recus : symboles dans le domaine frequentiel

% A COMPLETER
% 1. Appliquer la FFT
symboles_recus =fft(signal_temporel, N, 1);
% 2. Extraire les symboles utiles ( selon votre mapping )

end