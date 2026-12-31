function result = rounded_avg(n, m)
%ROUNDED_AVG Rounded average of a range of integers, in binary.
%   RESULT = ROUNDED_AVG(N, M) takes two positive integers N and M, and
%   computes the average of the integers from N through M (including N and M).
%   The average is rounded to the nearest integer (a tie is rounded to the
%   nearest even integer) and converted to binary: RESULT is a char row
%   vector that starts with the prefix '0b'.
%   If N is greater than M, RESULT is the number -1.
%
%   Examples:
%       rounded_avg(1, 5)    returns '0b11'
%       rounded_avg(7, 5)    returns -1
%       rounded_avg(10, 20)  returns '0b1111'
%       rounded_avg(20, 33)  returns '0b11010'

    if n > m
        result = -1;
        return;
    end

    % The average of consecutive integers is the midpoint of the range.
    total = n + m;
    average = floor(total / 2);
    if mod(total, 2) == 1
        % The midpoint is a tie: choose the even neighbor.
        average = average + mod(average, 2);
    end
    result = ['0b', dec2bin(average)];
end
