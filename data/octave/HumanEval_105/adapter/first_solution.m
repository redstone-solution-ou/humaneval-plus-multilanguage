function names = by_length(arr)
%BY_LENGTH Names of the digits of an array, in descending order.
%   NAMES = BY_LENGTH(ARR) takes a row vector of integers ARR, sorts the
%   integers that are between 1 and 9 inclusive, reverses the resulting
%   array, and then replaces each digit by its corresponding name from
%   'One', 'Two', 'Three', 'Four', 'Five', 'Six', 'Seven', 'Eight', 'Nine'.
%   NAMES is a row cell array of char vectors.
%
%   For example:
%     arr = [2, 1, 1, 4, 5, 8, 2, 3]
%           -> sort arr    -> [1, 1, 2, 2, 3, 4, 5, 8]
%           -> reverse arr -> [8, 5, 4, 3, 2, 2, 1, 1]
%     by_length(arr) returns
%     {'Eight', 'Five', 'Four', 'Three', 'Two', 'Two', 'One', 'One'}
%
%   If the array is empty, return an empty cell array:
%     by_length(zeros(1, 0)) returns cell(1, 0)
%
%   If the array has any strange number, ignore it:
%     arr = [1, -1, 55]
%           -> sort arr    -> [-1, 1, 55]
%           -> reverse arr -> [55, 1, -1]
%     by_length(arr) returns {'One'}
    digitNames = {'One', 'Two', 'Three', 'Four', 'Five', ...
                  'Six', 'Seven', 'Eight', 'Nine'};
    digits = sort(arr(arr >= 1 & arr <= 9), 'descend');
    names = cell(1, numel(digits));
    for k = 1:numel(digits)
        names{k} = digitNames{digits(k)};
    end
end
