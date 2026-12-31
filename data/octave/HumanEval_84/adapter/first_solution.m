function binaryStr = solve(N)
%SOLVE Sum of the decimal digits of N, written in binary.
%   binaryStr = SOLVE(N) returns the sum of the decimal digits of the
%   integer N as a char row vector that holds its binary representation,
%   without leading zeros.
%
%   Input:
%     N - integer-valued double scalar, 0 <= N <= 10000
%   Output:
%     binaryStr - char row vector of '0' and '1'
%
%   Examples:
%     solve(1000)   % the sum of the digits is 1, returns '1'
%     solve(150)    % the sum of the digits is 6, returns '110'
%     solve(147)    % the sum of the digits is 12, returns '1100'

    digitSum = sum(sprintf('%d', N) - '0');
    binaryStr = dec2bin(digitSum);
end
