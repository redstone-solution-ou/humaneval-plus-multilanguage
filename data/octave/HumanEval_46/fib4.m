function result = fib4(n)
%FIB4 Compute the n-th element of the Fib4 number sequence.
%   RESULT = FIB4(N) returns the N-th element of the Fib4 sequence, a
%   sequence similar to the Fibonacci sequence that is defined as follows:
%       fib4(0) -> 0
%       fib4(1) -> 0
%       fib4(2) -> 2
%       fib4(3) -> 0
%       fib4(n) -> fib4(n-1) + fib4(n-2) + fib4(n-3) + fib4(n-4)
%
%   N is a nonnegative integer, and RESULT is a double that holds an integer.
%   Please write a function to efficiently compute the N-th element of the
%   Fib4 number sequence. Do not use recursion.
%
%   Examples:
%       >> fib4(5)
%       ans = 4
%       >> fib4(6)
%       ans = 8
%       >> fib4(7)
%       ans = 14

    % window holds fib4(k), fib4(k+1), fib4(k+2), fib4(k+3), from k = 0
    window = [0, 0, 2, 0];
    for k = 1:n
        window = [window(2:4), sum(window)];
    end
    result = window(1);
end
