function count = count_nums(arr)
%COUNT_NUMS Count the elements whose sum of signed digits is positive.
%   count = COUNT_NUMS(arr) takes a row vector arr of integers (stored as
%   doubles) and returns the number of elements which have a sum of
%   digits > 0.
%
%   If a number is negative, then its first signed digit is negative:
%   e.g. -123 has signed digits -1, 2, and 3.
%
%   The vector arr may be empty.
%
%   Examples:
%      count_nums([])            % returns 0
%      count_nums([-1, 11, -11]) % returns 1
%      count_nums([1, 1, 2])     % returns 3

    count = 0;
    for k = 1:numel(arr)
        if signed_digit_sum(arr(k)) > 0
            count = count + 1;
        end
    end
end

function total = signed_digit_sum(n)
%SIGNED_DIGIT_SUM Sum of the digits of n, the first one carrying the sign.
    digits = sprintf('%d', abs(n)) - '0';
    if n < 0
        digits(1) = -digits(1);
    end
    total = sum(digits);
end
