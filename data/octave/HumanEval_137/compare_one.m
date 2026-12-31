function result = compare_one(a, b)
%COMPARE_ONE Return the larger of two real numbers, in its given type.
%   RESULT = COMPARE_ONE(A, B) takes two values, each of which is either a
%   numeric scalar (double) or a char row vector representing a real number,
%   and returns the larger one, unchanged and in its given type.
%   RESULT is the empty matrix [] if the values are equal.
%
%   Note: If a real number is represented as a char vector, the decimal
%   separator might be '.' or ','.
%
%   Examples:
%       compare_one(1, 2.5)       % returns 2.5
%       compare_one(1, '2,3')     % returns '2,3'
%       compare_one('5,1', '6')   % returns '6'
%       compare_one('1', 1)       % returns []

    x = to_number(a);
    y = to_number(b);
    if x == y
        result = [];
    elseif x > y
        result = a;
    else
        result = b;
    end
end

function x = to_number(value)
%TO_NUMBER Convert a numeric scalar or a char vector to a double.
    if ischar(value)
        x = str2double(strrep(value, ',', '.'));
    else
        x = value;
    end
end
