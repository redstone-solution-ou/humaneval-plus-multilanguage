function tf = prime_length(str)
%PRIME_LENGTH True if the length of a string is a prime number.
%   TF = PRIME_LENGTH(STR) takes a char row vector STR and returns true if
%   the number of characters in STR is a prime number, and false otherwise.
%
%   STR holds the UTF-8 bytes of the text. The length is the number of
%   characters (code points), so a character that is encoded with several
%   bytes counts once.
%
%   Examples:
%       prime_length('Hello')    % returns true
%       prime_length('abcdcba')  % returns true
%       prime_length('kittens')  % returns true
%       prime_length('orange')   % returns false
    tf = isprime(count_characters(str));
end

function n = count_characters(str)
%COUNT_CHARACTERS Number of code points in a char array of UTF-8 bytes.
    bytes = double(str);
    % Continuation bytes (128 to 191) do not start a character.
    n = nnz(bytes < 128 | bytes >= 192);
end
