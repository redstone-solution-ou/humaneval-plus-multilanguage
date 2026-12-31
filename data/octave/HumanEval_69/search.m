function result = search(lst)
%SEARCH Greatest integer whose frequency is at least its own value.
%   RESULT = SEARCH(LST) takes a non-empty row vector LST of positive
%   integers and returns the greatest integer that is greater than zero and
%   has a frequency greater than or equal to the value of the integer itself.
%   The frequency of an integer is the number of times it appears in LST.
%   If no such value exists, RESULT is -1.
%
%   Examples:
%       search([4, 1, 2, 2, 3, 1])           % returns 2
%       search([1, 2, 2, 3, 3, 3, 4, 4, 4])  % returns 3
%       search([5, 5, 4, 4, 4])              % returns -1

    result = -1;
    candidates = unique(lst);
    for k = 1:numel(candidates)
        value = candidates(k);
        if value > 0 && sum(lst == value) >= value
            result = value;
        end
    end
end
