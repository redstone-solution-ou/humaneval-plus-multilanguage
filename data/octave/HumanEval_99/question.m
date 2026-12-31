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
    error('not implemented');
end
