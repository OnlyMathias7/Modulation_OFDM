function signal_avec_CP = ajouterCP ( signal_OFDM , N_CP )
% signal_OFDM : signal OFDM temporel
% N_CP : longueur du prefixe cyclique
% signal_avec_CP : signal avec CP insere


% A COMPLETER
% 1. Extraire les N_CP derniers echantillons
rajout = signal_OFDM(end-N_CP+1:end);
signal_avec_CP = [ rajout ; signal_OFDM ];


% 2. Les concatener au debut du signal
end