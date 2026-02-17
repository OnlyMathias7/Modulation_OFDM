function symboles = modulationQPSK ( bits )
% bits : vecteur de bits (0 ou 1)
% symboles : vecteur de symboles QPSK complexes

% Verification que le nombre de bits est pair
if mod ( length ( bits ) , 2) ~= 0
	error ("Le? nombre ?de? bits ? doit ? etre ? pair ? pour ? QPSK ") ;
end
N = size(bits,2)/2;
bits_map = reshape(bits, 2, N);

for i=1:N
    
    switch num2str(bits_map(:,i))
        case ['0';'0']
            symboles(i) = (1+1*j)/sqrt(2);
        case ['0';'1']
            symboles(i) = (1-1*j)/sqrt(2);
        case ['1';'0']
            symboles(i) = (-1+1*j)/sqrt(2);
        case ['1';'1']
            symboles(i) = (-1-1*j)/sqrt(2);
    end
end


end