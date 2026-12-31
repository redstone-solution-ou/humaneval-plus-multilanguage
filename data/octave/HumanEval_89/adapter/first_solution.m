function result = encrypt(s)
%ENCRYPT Encrypt a string with a rotated alphabet.
%   RESULT = ENCRYPT(S) takes a char row vector S and returns a char row
%   vector of the same size, encrypted with the alphabet being rotated.
%   The alphabet is rotated in a manner such that the letters shift down
%   by two multiplied to two places. Only the lowercase letters 'a' to 'z'
%   are rotated: all the other characters stay unchanged.
%
%   For example:
%     encrypt('hi')         returns 'lm'
%     encrypt('asdfghjkl')  returns 'ewhjklnop'
%     encrypt('gf')         returns 'kj'
%     encrypt('et')         returns 'ix'
    shift = 2 * 2;
    result = s;
    isLower = s >= 'a' & s <= 'z';
    result(isLower) = char(mod(s(isLower) - 'a' + shift, 26) + 'a');
end
