function signal_recu = transmissionCanal ( signal_emis , h , SNR_dB )
% signal_emis : signal a transmettre
% h : reponse impulsionnelle du canal
% SNR_dB : rapport signal sur bruit en dB
% signal_recu : signal apres canal et ajout de bruit

% A COMPLETER
% 1. Convolution du signal avec la reponse du canal
%sc = conv(signal_emis,h);
sc = filter( h, 1, signal_emis);
% 2. Calcul de la puissance du signal
alpha = sqrt(var(sc)/(10.^(SNR_dB/10)));
% 3. Ajout d’un bruit blanc gaussien complexe ( AWGN )
b = complex(randn(length(sc),1), randn(length(sc),1));
b = b/std(b);
% en fonction du SNR souhaite
signal_recu = sc + alpha*b;

end