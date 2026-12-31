function [s, p] = sum_product(numbers)
%SUM_PRODUCT Sum and product of all the integers in a vector.
%   [S, P] = SUM_PRODUCT(NUMBERS) returns the sum S and the product P of all
%   the integers in the row vector NUMBERS.
%   The sum of an empty vector is 0, and the product of an empty vector is 1.
%
%   Examples:
%     [s, p] = sum_product([])
%     % s = 0, p = 1
%
%     [s, p] = sum_product([1, 2, 3, 4])
%     % s = 10, p = 24

    s = sum(numbers);
    if any(numbers == 0)
        % Avoids Inf * 0 = NaN when a partial product overflows.
        p = 0;
    else
        p = prod(numbers);
    end
end
