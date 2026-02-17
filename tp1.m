clc, clear, close all,

% Parametres du systeme OFDM
N = 64; % Nombre de sous - porteuses
N_CP = 32; % Longueur du prefixe cyclique
M = 10; % Nombre de symboles OFDM
N_bits = M * N * 2; % Nombre total de bits (2 bits / symbole QPSK )

% Generation des bits aleatoires
bits = randi ([0 1] , 1 , N_bits ) ;
% Modulation QPSK
symboles = modulationQPSK ( bits ) ;

% Reshape en matrice ( chaque colonne = un symbole OFDM )
symboles_mat = reshape ( symboles , N , M ) ;

% Generation de la trame OFDM
signal_emis = [];
for i = 1: M
    sig_ofdm = modulationOFDM ( symboles_mat (: , i ) , N ) ;
    sig_avec_cp = ajouterCP ( sig_ofdm , N_CP ) ;
	signal_emis = [ signal_emis ; sig_avec_cp ];
end

% Creation du canal multi - trajets
%h = canalMultitrajets(20 , [0 3 8] , [1 , 0.5* exp(1j*pi /4) , 0.3* exp( -1j *pi /3) ]);
h = canalMultitrajets(20 , [0 3 8 19] , [1 ,0.6*exp(1j*pi /4) , 0.3* exp( -1j *pi /3), 0.8* exp( -1j *pi /3) ]);


% Transmission
SNR_dB = 30;
signal_recu = transmissionCanal( signal_emis , h , SNR_dB );
signal_sans_CP = supprimerCP(signal_recu , M , N , N_CP);

% Reception et demodulation
signal_demo = demodulationOFDM(signal_sans_CP, N);
figure
plot(real(signal_demo), imag(signal_demo), 'o');

signal_egaliser = egalisation(signal_demo, h, N);
figure
plot(real(signal_egaliser), imag(signal_egaliser), 'o');
% Calcul du BER
% (à completer )



