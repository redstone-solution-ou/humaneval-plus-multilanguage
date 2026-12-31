function result = choose_num(x, y)
%CHOOSE_NUM Biggest even integer in an inclusive range.
%   RESULT = CHOOSE_NUM(X, Y) takes two positive integers X and Y and
%   returns the biggest even integer that is in the range [X, Y]
%   inclusive. If there is no such number, RESULT is -1.
%
%   Examples:
%       choose_num(12, 15)  % returns 14
%       choose_num(13, 12)  % returns -1

    result = y - mod(y, 2);
    if result < x
        result = -1;
    end
end
