function p = digits(n)
%DIGITS Product of the odd digits of a positive integer.
%   P = DIGITS(N) returns the product of the odd decimal digits of the
%   positive integer N. N is a double that holds an integer of at most 2^53.
%   P is 0 if all the digits of N are even.
%
%   Examples:
%       digits(1)     % returns 1
%       digits(4)     % returns 0
%       digits(235)   % returns 15

    d = sprintf('%d', n) - '0';
    oddDigits = d(mod(d, 2) == 1);
    if isempty(oddDigits)
        p = 0;
    else
        p = prod(oddDigits);
    end
end
