function [evenCount, oddCount] = even_odd_palindrome(n)
%EVEN_ODD_PALINDROME Count the even and odd integer palindromes from 1 to n.
%   [evenCount, oddCount] = EVEN_ODD_PALINDROME(n) takes a positive integer n
%   and returns the number of even and the number of odd integer palindromes
%   that fall within the range 1:n, inclusive.
%
%   Example 1:
%
%       [evenCount, oddCount] = even_odd_palindrome(3)
%       % evenCount = 1, oddCount = 2
%
%       Explanation:
%       The integer palindromes are 1, 2, 3. One of them is even, and two of
%       them are odd.
%
%   Example 2:
%
%       [evenCount, oddCount] = even_odd_palindrome(12)
%       % evenCount = 4, oddCount = 6
%
%       Explanation:
%       The integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Four of
%       them are even, and six of them are odd.
%
%   Notes:
%       1. 1 <= n <= 10^3
%       2. evenCount and oddCount are numeric scalars: the number of even and
%          odd integer palindromes, respectively.
    evenCount = 0;
    oddCount = 0;
    for k = 1:n
        if is_palindrome(k)
            if mod(k, 2) == 0
                evenCount = evenCount + 1;
            else
                oddCount = oddCount + 1;
            end
        end
    end
end

function tf = is_palindrome(k)
%IS_PALINDROME True if the decimal digits of k read the same both ways.
    digits = sprintf('%d', k);
    tf = strcmp(digits, fliplr(digits));
end
