function result = will_it_fly(q, w)
%WILL_IT_FLY Determine whether the object q will fly.
%   RESULT = WILL_IT_FLY(Q, W) returns true if the object Q will fly, and
%   false otherwise. Q is a row vector of numbers (possibly empty) and W is
%   a numeric scalar. RESULT is a logical scalar.
%
%   The object Q will fly if it is balanced (it is a palindromic vector) and
%   the sum of its elements is less than or equal to the maximum possible
%   weight W.
%
%   Examples:
%       will_it_fly([1, 2], 5)       % returns false
%       % 1+2 is less than the maximum possible weight, but it's unbalanced.
%
%       will_it_fly([3, 2, 3], 1)    % returns false
%       % It's balanced, but 3+2+3 is more than the maximum possible weight.
%
%       will_it_fly([3, 2, 3], 9)    % returns true
%       % 3+2+3 is less than the maximum possible weight, and it's balanced.
%
%       will_it_fly([3], 5)          % returns true
%       % 3 is less than the maximum possible weight, and it's balanced.

    q = q(:);
    result = isequal(q, flipud(q)) && sum(q) <= w;
end
