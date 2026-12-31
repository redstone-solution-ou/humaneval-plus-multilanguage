function tf = is_simple_power(x, n)
%IS_SIMPLE_POWER True if a number is a simple power of another number.
%   TF = IS_SIMPLE_POWER(X, N) returns true if the number X is a simple
%   power of N, and false in other cases. X is a simple power of N if
%   N^k == X for some integer k.
%
%   X and N are integer-valued double scalars, and TF is a logical scalar.
%
%   For example:
%       is_simple_power(1, 4)  % => true
%       is_simple_power(2, 2)  % => true
%       is_simple_power(8, 2)  % => true
%       is_simple_power(3, 2)  % => false
%       is_simple_power(3, 1)  % => false
%       is_simple_power(5, 3)  % => false

    if x == 1
        tf = true;              % n^0 == 1
    elseif x == 0 || n == 0
        tf = (x == n);          % only 0 is a positive power of 0
    elseif abs(n) == 1
        tf = (x == n);          % x == 1 is already handled
    else
        % Divide out the factors of n: each division is exact.
        while mod(x, n) == 0
            x = x / n;
        end
        tf = (x == 1);
    end
end
