function count = hex_key(num)
%HEX_KEY Count the hexadecimal digits of a number that are primes.
%   COUNT = HEX_KEY(NUM) receives a hexadecimal number as a char row vector
%   NUM and returns the number of its hexadecimal digits that are primes
%   (a prime number, or a prime, is a natural number greater than 1 that is
%   not a product of two smaller natural numbers).
%
%   Hexadecimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F.
%   Prime numbers are 2, 3, 5, 7, 11, 13, 17, ...
%   So you have to count the occurrences of the following digits:
%   2, 3, 5, 7, B (= decimal 11), D (= decimal 13).
%
%   Note: you may assume that the input is always a correct hexadecimal
%   number or an empty char array, and that the symbols A, B, C, D, E, F are
%   always uppercase.
%
%   Examples:
%      hex_key('AB')                 % returns 1
%      hex_key('1077E')              % returns 2
%      hex_key('ABED1A33')           % returns 4
%      hex_key('123456789ABCDEF0')   % returns 6
%      hex_key('2020')               % returns 2

    count = nnz(ismember(num, '2357BD'));
end
