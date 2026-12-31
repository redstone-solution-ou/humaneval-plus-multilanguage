function result = is_multiply_prime(a)
%IS_MULTIPLY_PRIME True if a number is the product of exactly 3 primes.
%   RESULT = IS_MULTIPLY_PRIME(A) returns true if the integer scalar A is
%   the product of 3 prime numbers (not necessarily distinct), and false
%   otherwise. A is less than 100, and it can be zero or negative.
%
%   Example:
%       is_multiply_prime(30)   % returns true, because 30 = 2 * 3 * 5

    % The smallest product of 3 primes is 2 * 2 * 2 = 8.
    result = a >= 8 && numel(factor(a)) == 3;
end
