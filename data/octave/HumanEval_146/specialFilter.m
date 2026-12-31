function count = specialFilter(nums)
%SPECIALFILTER Count the numbers above 10 whose first and last digits are odd.
%   count = SPECIALFILTER(nums) takes a row vector of integers nums and
%   returns the number of elements that are greater than 10 and whose first
%   and last digits are both odd (1, 3, 5, 7, 9). For an empty vector,
%   count is 0.
%
%   Examples:
%       specialFilter([15, -73, 14, -15])          % returns 1
%       specialFilter([33, -2, -3, 45, 21, 109])   % returns 2

    count = 0;
    for k = 1:numel(nums)
        n = nums(k);
        if n > 10 && mod(n, 2) == 1 && mod(firstDigit(n), 2) == 1
            count = count + 1;
        end
    end
end

function d = firstDigit(n)
%FIRSTDIGIT Leading decimal digit of a positive integer.
    d = n;
    while d >= 10
        d = floor(d / 10);
    end
end
