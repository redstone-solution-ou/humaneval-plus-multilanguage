function result = f(n)
%F Row vector of factorials and sums.
%   RESULT = F(N) takes a nonnegative integer N and returns a 1-by-N row
%   vector, such that the value of the element at index i is the factorial
%   of i if i is even, or the sum of the numbers from 1 to i otherwise.
%   i starts from 1.
%   The factorial of i is the multiplication of the numbers from 1 to i
%   (1 * 2 * ... * i).
%   When N is 0, RESULT is an empty row vector, zeros(1, 0).
%
%   Example:
%       f(5)   % returns [1, 2, 6, 24, 15]

    result = zeros(1, n);
    total = 0;
    product = 1;
    for i = 1:n
        total = total + i;
        product = product * i;
        if mod(i, 2) == 0
            result(i) = product;
        else
            result(i) = total;
        end
    end
end
