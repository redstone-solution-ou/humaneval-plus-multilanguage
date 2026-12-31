function result = truncate_number(number)
%TRUNCATE_NUMBER Return the decimal part of a positive number.
%   RESULT = TRUNCATE_NUMBER(NUMBER) takes a positive floating point scalar
%   NUMBER, which can be decomposed into an integer part (largest integer
%   not greater than NUMBER) and decimals (leftover part, always smaller
%   than 1), and returns the decimal part.
%
%   Example:
%       truncate_number(3.5)
%       % ans = 0.5000

    result = number - floor(number);
end
