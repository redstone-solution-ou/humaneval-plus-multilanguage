function count = fizz_buzz(n)
%FIZZ_BUZZ Count the digit 7 in the multiples of 11 or 13 below n.
%   COUNT = FIZZ_BUZZ(N) returns the number of times the digit 7 appears in
%   the nonnegative integers less than N which are divisible by 11 or 13.
%   N is an integer-valued double scalar, and so is COUNT.
%
%   Examples:
%       fizz_buzz(50)   % returns 0
%       fizz_buzz(78)   % returns 2
%       fizz_buzz(79)   % returns 3

    values = 0:(n - 1);
    values = values(mod(values, 11) == 0 | mod(values, 13) == 0);
    count = 0;
    while any(values > 0)
        count = count + sum(mod(values, 10) == 7);
        values = floor(values / 10);
    end
end
