function encoded = encode(message)
%ENCODE Encode a message by swapping case and shifting vowels.
%   ENCODED = ENCODE(MESSAGE) takes a message, given as a char row vector,
%   and encodes it in such a way that it swaps the case of all letters and
%   replaces all vowels in the message with the letter that appears 2 places
%   ahead of that vowel in the English alphabet. The result is a char row
%   vector.
%   Assume only letters.
%
%   Examples:
%       encode('test')
%           % returns 'TGST'
%       encode('This is a message')
%           % returns 'tHKS KS C MGSSCGG'

    isLower = message >= 'a' & message <= 'z';
    isUpper = message >= 'A' & message <= 'Z';
    isVowel = ismember(message, 'aeiouAEIOU');

    % Upper and lower case ASCII letters are 32 codes apart.
    codes = double(message) - 32 * isLower + 32 * isUpper + 2 * isVowel;
    encoded = char(codes);
end
