function count = starts_one_ends(n)
%STARTS_ONE_ENDS Count the n-digit numbers that start or end with 1.
%   count = STARTS_ONE_ENDS(n) returns, for a positive integer n, the count
%   of the n-digit positive integers that start or end with 1.
%
%   n and count are double scalars that hold integer values.

    if n == 1
        count = 1;
    else
        % Start with 1: 10^(n-1). End with 1: 9*10^(n-2). Both: 10^(n-2).
        count = 18 * 10^(n - 2);
    end
end
