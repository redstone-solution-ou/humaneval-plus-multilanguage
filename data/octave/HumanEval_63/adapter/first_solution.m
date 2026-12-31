function result = fibfib(n)
%FIBFIB Compute the n-th element of the FibFib number sequence.
%   RESULT = FIBFIB(N) returns the N-th element of the FibFib sequence, a
%   sequence similar to the Fibonacci sequence that is defined as follows:
%
%       fibfib(0) == 0
%       fibfib(1) == 0
%       fibfib(2) == 1
%       fibfib(n) == fibfib(n-1) + fibfib(n-2) + fibfib(n-3)
%
%   N is a nonnegative integer. N and RESULT are double scalars, and RESULT
%   is an integer of at most 2^53. Write a function that computes the N-th
%   element efficiently.
%
%   Examples:
%       >> fibfib(1)
%       ans = 0
%       >> fibfib(5)
%       ans = 4
%       >> fibfib(8)
%       ans = 24

    result = 0;
    second = 0;
    third = 1;
    for k = 1:n
        next = result + second + third;
        result = second;
        second = third;
        third = next;
    end
end
