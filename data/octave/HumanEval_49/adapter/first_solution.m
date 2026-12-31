function result = modp(n, p)
%MODP Power of two modulo p.
%   RESULT = MODP(N, P) returns 2^N modulo P, where N is a nonnegative
%   integer and P is a positive integer. Be aware of numerics: 2^N can be
%   far too large for a double to hold exactly.
%
%   Examples:
%       modp(3, 5)       % returns 3
%       modp(1101, 101)  % returns 2
%       modp(0, 101)     % returns 1
%       modp(3, 11)      % returns 8
%       modp(100, 101)   % returns 1

    % Square-and-multiply: every intermediate value stays below p^2.
    result = mod(1, p);
    base = mod(2, p);
    while n > 0
        if mod(n, 2) == 1
            result = mod(result * base, p);
        end
        base = mod(base * base, p);
        n = floor(n / 2);
    end
end
