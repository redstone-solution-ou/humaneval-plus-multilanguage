function result = fib(n)
%FIB Return the n-th Fibonacci number.
%   RESULT = FIB(N) returns the N-th Fibonacci number as an int64 scalar.
%   N is a nonnegative integer stored in a double. The result must be exact,
%   also when it is larger than flintmax.
%
%   Examples:
%       fib(10)   % returns int64(55)
%       fib(1)    % returns int64(1)
%       fib(8)    % returns int64(21)

    result = int64(0);
    following = int64(1);
    for k = 1:n
        previous = result;
        result = following;
        following = previous + following;
    end
end
