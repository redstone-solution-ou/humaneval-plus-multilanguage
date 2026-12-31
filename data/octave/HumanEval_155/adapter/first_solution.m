function counts = even_odd_count(num)
%EVEN_ODD_COUNT Count the even and odd decimal digits of an integer.
%   counts = EVEN_ODD_COUNT(num) returns the 1-by-2 row vector
%   [evens, odds], where evens is the number of even digits and odds is
%   the number of odd digits of the integer num. The sign of num is ignored.
%
%   Examples:
%       even_odd_count(-12)   % returns [1, 1]
%       even_odd_count(123)   % returns [1, 2]

    digits = sprintf('%.0f', abs(num)) - '0';
    odds = sum(mod(digits, 2) == 1);
    counts = [numel(digits) - odds, odds];
end
