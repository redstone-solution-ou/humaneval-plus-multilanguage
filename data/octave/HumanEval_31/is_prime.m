function result = is_prime(n)
%IS_PRIME True if a given number is prime.
%   RESULT = IS_PRIME(N) returns true if the integer N is prime, and false
%   otherwise. N is a double scalar that holds an integer, and RESULT is a
%   logical scalar.
%
%   Examples:
%      is_prime(6)      % returns false
%      is_prime(101)    % returns true
%      is_prime(11)     % returns true
%      is_prime(13441)  % returns true
%      is_prime(61)     % returns true
%      is_prime(4)      % returns false
%      is_prime(1)      % returns false

    if n < 2
        result = false;
    elseif n < 4
        result = true;
    elseif mod(n, 2) == 0
        result = false;
    else
        divisors = 3:2:floor(sqrt(n));
        result = all(mod(n, divisors) ~= 0, 2);
    end
end
