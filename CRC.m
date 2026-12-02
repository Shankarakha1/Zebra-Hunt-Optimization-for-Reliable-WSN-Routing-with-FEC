function [Err ]= CRC(message, generatorPolynomial)

    % Convert message and generator polynomial to binary vectors
    messageBin = dec2bin(double(message), 8);
    messageBin = messageBin(:)' - '0'; % Convert to binary vector

    generatorPolynomialBin = dec2bin(generatorPolynomial, 32);
    generatorPolynomialBin = generatorPolynomialBin(:)' - '0'; % Convert to binary vector
    
    % Append zeros (padding) to the message for the CRC calculation
    messageBin = [messageBin, zeros(1, length(generatorPolynomialBin) - 1)];

    % Perform CRC calculation
    divisor = [generatorPolynomialBin, zeros(1, length(messageBin) - length(generatorPolynomialBin))];
    for i = 1:length(messageBin) - length(generatorPolynomialBin) + 1
        if messageBin(i) == 1
            % Perform XOR operation with segments of equal length
            segmentLength = length(generatorPolynomialBin);
            messageBin(i:i+segmentLength-1) = bitxor(messageBin(i:i+segmentLength-1), divisor(1:segmentLength));
        end
    end
    
    % Get the remainder (CRC bits)
    remainder = messageBin(end - length(generatorPolynomialBin) + 2:end);
   if  sum(remainder(:) == 1)>=sum(remainder(:) == 0)
       Err=1;
   elseif  sum(remainder(:) == 1)<=sum(remainder(:) == 0)
       Err=0;

   end

end

