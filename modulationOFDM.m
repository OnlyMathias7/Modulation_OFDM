function signal_temporel = modulationOFDM ( symboles , N )
% symboles : vecteur de symboles modules ( longueur <= N)
% N : nombre de sous - porteuses ( taille de l’ IFFT )
% signal_temporel : signal OFDM dans le domaine temporel

% A COMPLETER
% 1. Creer un vecteur de N zeros
% vecteur = zeros(N,1);
% 2. Placer les symboles ( centrer ou placer au debut )
% 3. Appliquer l’ IFFT
% 4. Forcer l’ annulation de la moyenne du signal temporel
signal_temporel = ifft(symboles);
signal_temporel = signal_temporel-mean(signal_temporel);

end