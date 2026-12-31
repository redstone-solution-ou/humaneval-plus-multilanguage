function result = eat(number, need, remaining)
%EAT Total number of eaten carrots and number of carrots left.
%   RESULT = EAT(NUMBER, NEED, REMAINING) solves this problem: you're a
%   hungry rabbit, and you already have eaten a certain number of carrots,
%   but now you need to eat more carrots to complete the day's meals.
%   RESULT is the 1-by-2 row vector
%       [total number of eaten carrots after your meals, ...
%        number of carrots left after your meals]
%   If there are not enough remaining carrots, you will eat all remaining
%   carrots, but will still be hungry.
%
%   Examples:
%       eat(5, 6, 10)   returns [11, 4]
%       eat(4, 8, 9)    returns [12, 1]
%       eat(1, 10, 10)  returns [11, 0]
%       eat(2, 11, 5)   returns [7, 0]
%
%   Inputs (integer-valued double scalars):
%       NUMBER     the number of carrots that you have eaten.
%       NEED       the number of carrots that you need to eat.
%       REMAINING  the number of remaining carrots that exist in stock.
%
%   Constraints:
%       0 <= NUMBER <= 1000
%       0 <= NEED <= 1000
%       0 <= REMAINING <= 1000
%
%   Have fun :)
    eaten = min(need, remaining);
    result = [number + eaten, remaining - eaten];
end
