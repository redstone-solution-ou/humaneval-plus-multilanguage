function seq = tri(n)
%TRI First n + 1 numbers of the Tribonacci sequence.
%   Everyone knows the Fibonacci sequence, it was studied deeply by
%   mathematicians in the last couple of centuries. However, what people
%   don't know is the Tribonacci sequence.
%   The Tribonacci sequence t is defined by the recurrence:
%       t(1) = 3
%       t(n) = 1 + n / 2, if n is even.
%       t(n) = t(n - 1) + t(n - 2) + t(n + 1), if n is odd.
%   For example:
%       t(2) = 1 + (2 / 2) = 2
%       t(4) = 3
%       t(3) = t(2) + t(1) + t(4)
%            = 2 + 3 + 3 = 8
%
%   SEQ = TRI(N) takes a non-negative integer N and returns a
%   1-by-(N + 1) row vector with the first N + 1 numbers of the
%   Tribonacci sequence, starting from t(0): SEQ(k + 1) is t(k).
%
%   Example:
%       tri(3)   % returns [1 3 2 8]

    seq = zeros(1, n + 1);
    for k = 0:n
        if mod(k, 2) == 0
            seq(k + 1) = 1 + k / 2;
        elseif k == 1
            seq(k + 1) = 3;
        else
            % t(k + 1) has an even index, so it is known directly.
            next = 1 + (k + 1) / 2;
            seq(k + 1) = seq(k) + seq(k - 1) + next;
        end
    end
end
