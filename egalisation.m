function symboles_egalises = egalisation( symboles_recus , H , N)
% symboles_recus : symboles dans le domaine frequentiel
% H : reponse frequentielle du canal ( FFT de h)
% symboles_egalises : symboles apres egalisation

% A COMPLETER
% Egalisation Zero - Forcing : diviser par H
H = fft(H,N);
% symboles_egalises = symboles_recus ./ H
% Attention aux divisions par zero
symboles_egalises = symboles_recus ./ H;

end