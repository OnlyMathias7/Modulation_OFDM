function h = canalMultitrajets (L , delais , gains )
% L : longueur maximale du canal
% delais : vecteur des retards (en echantillons )
% gains : vecteur des gains complexes de chaque trajet
% h : reponse impulsionnelle du canal

% A COMPLETER
% 1. Initialiser h avec des zeros
h = zeros(L,1);
% 2. Placer les gains aux positions correspondant aux delais
    for i=1:length(delais)
        j = delais(i);
        h(j+1)=gains(i);   
    end
end 