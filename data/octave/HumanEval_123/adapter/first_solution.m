function odds = get_odd_collatz(n)
%GET_ODD_COLLATZ Odd numbers in the Collatz sequence of n.
%   odds = GET_ODD_COLLATZ(n) takes a positive integer n (a double) and
%   returns a row vector, sorted in increasing order, that has the odd
%   numbers in the Collatz sequence of n.
%
%   The Collatz conjecture is a conjecture in mathematics that concerns a
%   sequence defined as follows: start with any positive integer n. Then
%   each term is obtained from the previous term as follows: if the previous
%   term is even, the next term is one half of the previous term. If the
%   previous term is odd, the next term is 3 times the previous term plus 1.
%   The conjecture is that no matter what value of n, the sequence will
%   always reach 1.
%
%   Notes:
%     1. The Collatz sequence of 1 is [1].
%     2. The returned row vector is sorted in increasing order.
%     3. n and all the odd numbers of its sequence are at most 2^53, but
%        an even number of the sequence can be larger than 2^53.
%
%   Example:
%     get_odd_collatz(5) returns [1 5]
%     % The Collatz sequence for 5 is [5 16 8 4 2 1], so the odd numbers
%     % are only 1 and 5.

    odds = 1;
    while n > 1
        if mod(n, 2) == 1
            odds(end + 1) = n;
            % (3*n + 1) / 2, without the intermediate value 3*n + 1, which
            % a double cannot always hold exactly.
            n = n + (n + 1) / 2;
        else
            n = n / 2;
        end
    end
    odds = sort(odds);
end
