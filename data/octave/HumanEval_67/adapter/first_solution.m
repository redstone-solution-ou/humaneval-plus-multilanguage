function mangoes = fruit_distribution(s, n)
%FRUIT_DISTRIBUTION Number of mangoes in a basket of fruit.
%   MANGOES = FRUIT_DISTRIBUTION(S, N) returns the number of mangoes in a
%   basket that contains only apples, oranges and mangoes. S is a char row
%   vector that gives the number of apples and the number of oranges in the
%   basket, and N is the total number of fruits in the basket.
%
%   Examples:
%       fruit_distribution('5 apples and 6 oranges', 19)     % 19 - 5 - 6 = 8
%       fruit_distribution('0 apples and 1 oranges', 3)      % 3 - 0 - 1 = 2
%       fruit_distribution('2 apples and 3 oranges', 100)    % 100 - 2 - 3 = 95
%       fruit_distribution('100 apples and 1 oranges', 120)  % 120 - 100 - 1 = 19
    counts = str2double(regexp(s, '\d+', 'match'));
    mangoes = n - sum(counts);
end
