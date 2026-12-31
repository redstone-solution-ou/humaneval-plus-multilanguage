function result = closest_integer(value)
%CLOSEST_INTEGER Round a number given as text to the closest integer.
%   RESULT = CLOSEST_INTEGER(VALUE) takes a char row vector VALUE that
%   represents a number and returns the closest integer to it, as a double.
%   If the number is equidistant from two integers, round it away from zero.
%
%   Examples:
%       closest_integer('10')      % returns 10
%       closest_integer('15.3')    % returns 15
%
%   Note:
%   Rounding away from zero means that if the given number is equidistant
%   from two integers, the one you should return is the one that is the
%   farthest from zero. For example, closest_integer('14.5') should
%   return 15 and closest_integer('-14.5') should return -15.

    % Work on the decimal digits, so that a long fraction such as
    % 1.49999999999999999999 is not rounded by the conversion to double.
    text = strtrim(value);
    negative = false;
    if ~isempty(text) && any(text(1) == '+-')
        negative = text(1) == '-';
        text = text(2:end);
    end

    exponent = 0;
    k = find(text == 'e' | text == 'E', 1);
    if ~isempty(k)
        exponent = str2double(text(k+1:end));
        text = text(1:k-1);
    end

    dot = find(text == '.', 1);
    if isempty(dot)
        digits = text;
        point = numel(text) + exponent;
    else
        digits = [text(1:dot-1), text(dot+1:end)];
        point = dot - 1 + exponent;
    end

    if point < 0
        % The magnitude is less than 0.1.
        result = 0;
        return;
    end
    if point > numel(digits)
        digits = [digits, repmat('0', 1, point - numel(digits))];
    end

    result = str2double(['0', digits(1:point)]);
    if point < numel(digits) && digits(point+1) >= '5'
        result = result + 1;
    end
    if negative && result > 0
        result = -result;
    end
end
