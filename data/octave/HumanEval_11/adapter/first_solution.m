function result = string_xor(a, b)
%STRING_XOR Binary XOR of two strings of 0s and 1s.
%   result = STRING_XOR(a, b) takes two char row vectors a and b that
%   consist only of the characters '1' and '0'. It performs a binary XOR
%   on these inputs and returns the result also as a char row vector.
%
%   Example:
%       string_xor('010', '110')   % returns '100'

    result = char('0' + (a ~= b));
end
