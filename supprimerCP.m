 function signal_OFDM = supprimerCP ( signal_avec_CP , N , L_S , L_CP )
% signal_avec_CP : signal recu avec CP
% N : nombre de sous - porteuses
% L_CP : longueur du prefixe cyclique
% L_S : longueur du symbole
% signal_OFDM : signal sans CP

% A COMPLETER
% 1. Extraire les echantillons apres le CP
M = L_S + L_CP;
signal_mat = reshape ( signal_avec_CP , M , N );
% Pour un symbole : echantillons de N_CP +1 a N_CP +N
signal_OFDM = [];
for i =1:size(signal_mat,2)
    signal_OFDM = [signal_OFDM signal_mat(L_CP+1:end,i)];
end