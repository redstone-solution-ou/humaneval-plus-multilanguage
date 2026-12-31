function count = get_max_triples(n)
%GET_MAX_TRIPLES Count the triples whose sum is a multiple of 3.
%   COUNT = GET_MAX_TRIPLES(N) takes a positive integer N. Create an integer
%   array a of length N where, for each i (1 <= i <= N), the value of a(i)
%   is i * i - i + 1.
%   Return the number of triples (a(i), a(j), a(k)) of a where i < j < k,
%   and a(i) + a(j) + a(k) is a multiple of 3.
%
%   Example:
%       >> get_max_triples(5)
%       ans = 1
%
%       Explanation:
%       a = [1, 3, 7, 13, 21]
%       The only valid triple is (1, 7, 13).

    % a(i) is a multiple of 3 when mod(i, 3) == 2, otherwise mod(a(i), 3) == 1.
    % A sum is a multiple of 3 only when all three remainders are equal.
    zeros_count = floor((n + 1) / 3);
    ones_count = n - zeros_count;
    count = choose3(zeros_count) + choose3(ones_count);
end

function c = choose3(m)
%CHOOSE3 Number of ways to choose 3 items out of m.
    c = m * (m - 1) * (m - 2) / 6;
end
