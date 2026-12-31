function result = count_up_to(n)
%COUNT_UP_TO Prime numbers less than n.
%   RESULT = COUNT_UP_TO(N) takes a non-negative integer N and returns a row
%   vector of all the prime numbers that are less than N, in increasing
%   order. When there are none, RESULT is an empty row vector, zeros(1, 0).
%
%   Examples:
%       count_up_to(5)   % returns [2, 3]
%       count_up_to(11)  % returns [2, 3, 5, 7]
%       count_up_to(0)   % returns zeros(1, 0)
%       count_up_to(20)  % returns [2, 3, 5, 7, 11, 13, 17, 19]
%       count_up_to(1)   % returns zeros(1, 0)
%       count_up_to(18)  % returns [2, 3, 5, 7, 11, 13, 17]
    if n <= 2
        result = zeros(1, 0);
        return;
    end

    % Sieve of Eratosthenes on 1..n-1
    limit = n - 1;
    is_prime = true(1, limit);
    is_prime(1) = false;
    for p = 2:floor(sqrt(limit))
        if is_prime(p)
            is_prime(p*p:p:limit) = false;
        end
    end
    result = find(is_prime);
end
