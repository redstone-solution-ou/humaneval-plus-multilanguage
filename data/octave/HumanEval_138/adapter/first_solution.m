function tf = is_equal_to_sum_even(n)
%IS_EQUAL_TO_SUM_EVEN True if n is the sum of exactly 4 positive even numbers.
%   TF = IS_EQUAL_TO_SUM_EVEN(N) evaluates whether the integer N can be
%   written as the sum of exactly 4 positive even numbers. N is an
%   integer-valued double scalar, and TF is a logical scalar.
%
%   Examples:
%       is_equal_to_sum_even(4)   % returns false
%       is_equal_to_sum_even(6)   % returns false
%       is_equal_to_sum_even(8)   % returns true

    % The smallest such sum is 2 + 2 + 2 + 2 = 8, and any larger even number
    % is reached by increasing one of the terms.
    tf = n >= 8 && mod(n, 2) == 0;
end
