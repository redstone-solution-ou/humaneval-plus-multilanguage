function roman = int_to_mini_roman(number)
%INT_TO_MINI_ROMAN Lowercase roman numeral of a positive integer.
%   roman = INT_TO_MINI_ROMAN(number) returns the roman numeral equivalent
%   of the positive integer number as a lowercase char row vector.
%
%   Restrictions: 1 <= number <= 1000
%
%   Examples:
%       int_to_mini_roman(19)     % returns 'xix'
%       int_to_mini_roman(152)    % returns 'clii'
%       int_to_mini_roman(426)    % returns 'cdxxvi'

    values = [1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1];
    symbols = {'m', 'cm', 'd', 'cd', 'c', 'xc', 'l', 'xl', 'x', 'ix', 'v', 'iv', 'i'};
    roman = '';
    for k = 1:numel(values)
        count = floor(number / values(k));
        roman = [roman, repmat(symbols{k}, 1, count)];
        number = number - count * values(k);
    end
end
